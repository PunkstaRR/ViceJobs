--!strict
-- ViceLyfe on the in-game phone (VISE 0.9.5+, game build 1.0.2.1).
--
-- Milestone 1: a ViceLyfe tile on the phone's home screen. It opens a borrowed Settings screen (so the phone's own
-- back button and sounds work) and, on top of it, a ViceLyfe page drawn into the phone in the player's hand.
-- The page lists our jobs; Up/Down moves, Accept picks. The jobs themselves are not ported yet: a pick only shows
-- a line on the page and writes to the VISE log.
--
-- The technique (Settings clone, label swap, render target on the hand phone) is from Ober Driver by armaku
-- (MIT, https://github.com/armaku-mods/OberDriver), which credits Sylvester404's VICEHUSTLING for drawing into the
-- phone's display. The drawing layer in lib/lyfe_phone.luau is Ober's, renamed. See OBER-LICENSE.txt.
--
-- UNTESTED in game. Check vise.log for lines starting "vicelyfe:".

local U = require("lyfe_util")
local Phone = require("lyfe_phone")

local call, log = U.call, U.log

local APP_NAME, APP_TITLE, APP_ICON = "ViceLyfe", "ViceLyfe", "media/lyfe_round.png"
local PHONE_CHANNEL = 0xC44A10D7
local MSG_FOCUS, MSG_ACTION = 0x984750E7, 0xB841988C
local ACTION_OPEN, ACTION_CLOSE, ACTION_BACK = 0xE15DE0A1, 0xDE4D21CB, 0x728E4B44
local CLONE_OF = 0xA4FEB6F7 -- stock Settings
local LBL_HEAD, LBL_HEAD_2, LBL_SUB = 0x3E223E66, 0x49B643BB, 0x8C61189D
local LBL_ROW0, LBL_ROW1, LBL_SECTION, LBL_ROW2 = 0xBF03BCA5, 0x26806143, 0x4E692A09, 0x22D8A919
local SCREEN_LABELS = { LBL_HEAD, LBL_HEAD_2, LBL_SUB, LBL_ROW0, LBL_ROW1, LBL_SECTION, LBL_ROW2 }

local W, H = Phone.W, Phone.H
local BG, CARD, SEL = { 1, 1, 1 }, { 3, 3, 3 }, { 9, 9, 9 } -- linear light: the phone shows these far brighter
local WHITE, GREY, GREEN = { 225, 225, 225 }, { 120, 120, 120 }, { 50, 205, 60 }

local ITEMS = {
    { id = "air", name = "Air ambulance", hint = "Fly to a call, bring the patient in" },
    { id = "vip", name = "VIP transfers", hint = "Fly a passenger between pads" },
    { id = "tow", name = "Tow truck", hint = "Collect a broken-down car" },
    { id = "earn", name = "Earnings", hint = "What the jobs have paid" },
    { id = "set", name = "Settings", hint = "Volume, calls, saved places" },
}

local state = {
    app_id = nil :: number?,
    asked = false,
    open = false, -- our page is up
    sel = 1,
    note = "",
    note_until = 0,
}

local function gameui_phone(): any
    local g = (vise :: any).gameui
    return if g ~= nil then g.phone else nil
end

local function set_words(label: number, words: string)
    call("VISE::_SET_TEXT_LABEL", "u32,str->b", label, words)
end

local function setup_app()
    state.asked = true
    local phone = gameui_phone()
    if phone == nil or phone.app_add == nil then
        log("no vise.gameui.phone.app_add: this VISE is too old for phone apps")
        return
    end
    local icon: any = 0
    local g = (vise :: any).gameui
    if g.picture_load ~= nil then
        local ok, key = pcall(g.picture_load, APP_ICON, "lyfe_icon")
        if ok and key then
            icon = key
        end
    end
    local ok, id, err = pcall(phone.app_add, APP_NAME, APP_TITLE, icon, CLONE_OF)
    if ok and type(id) == "number" and id ~= 0 then
        state.app_id = id
    end
    log(string.format("phone tile: %s %s", tostring(if ok then id else "error"), tostring(if ok then err else id)))
end

local function launches(): number
    local phone, id = gameui_phone(), state.app_id
    if id == nil or phone == nil or phone.app_poll == nil then
        return 0
    end
    local n = 0
    for _ = 1, 8 do
        local ok, got = pcall(phone.app_poll, id)
        if not (ok and got == id) then
            break
        end
        n += 1
    end
    return n
end

-- The words the borrowed Settings screen is built with (read when it builds).
local function screen_words(on: boolean)
    if on then
        set_words(LBL_HEAD, APP_TITLE)
        set_words(LBL_HEAD_2, APP_TITLE)
        set_words(LBL_SUB, "")
        set_words(LBL_ROW0, "")
        set_words(LBL_ROW1, "")
        set_words(LBL_SECTION, "")
        set_words(LBL_ROW2, "")
    else
        for _, label in SCREEN_LABELS do
            call("VISE::_CLEAR_TEXT_LABEL", "u32->b", label)
        end
    end
end

local function open_page()
    screen_words(true)
    state.open = true
    state.sel = 1
    log("page opened")
end

local function close_page()
    if state.open then
        screen_words(false)
        state.open = false
        log("page closed")
    end
end

local function pick(i: number)
    local item = ITEMS[i]
    state.note = item.name .. ": not ported yet"
    state.note_until = U.clock + 3
    log("picked " .. item.id)
end

local focus_ours_at: number? = nil
local function focus_tick()
    local phone = gameui_phone()
    if state.app_id == nil or phone == nil or phone.screen_state == nil then
        return
    end
    local ok, s = pcall(phone.screen_state)
    if not ok or type(s) ~= "table" then
        return
    end
    if state.open and s.home_active == false then
        close_page()
    end
    if s.focused_app_kind == "vise_app" and s.focused_app_id == state.app_id then
        focus_ours_at = U.clock
    elseif s.focused_app_kind ~= "none" then
        focus_ours_at = nil
    end
end

local function phone_tick()
    local okp, pending = pcall(vise.native.call, "UIEVENTS::EVENTS_UI_IS_PENDING", "u32->b", PHONE_CHANNEL)
    if not okp or not pending then
        return
    end
    local msg = buffer.create(128)
    local ok, got = pcall(vise.native.call, "UIEVENTS::EVENTS_UI_PEEK_MESSAGE", "u32,buf->b", PHONE_CHANNEL, msg)
    if not ok or not got then
        return
    end
    local kind, arg = buffer.readu32(msg, 0), buffer.readu32(msg, 8)
    if kind == MSG_FOCUS and arg ~= 0 and state.open then
        close_page() -- back on the home grid
    elseif kind == MSG_ACTION and arg == ACTION_OPEN and not state.open then
        local ago = if focus_ours_at ~= nil then U.clock - (focus_ours_at :: number) else math.huge
        if launches() > 0 or ago < 0.5 then
            open_page()
        end
    elseif kind == MSG_ACTION and (arg == ACTION_CLOSE or arg == ACTION_BACK) then
        close_page()
    elseif state.open and kind == MSG_ACTION then
        -- A press inside our screen: taken off the queue so the Settings script does not act on it.
        call("UIEVENTS::EVENTS_UI_POP_MESSAGE", "u32->", PHONE_CHANNEL)
    end
end

-- Our own Up/Down/Accept: the controls are disabled for the game (so the Settings rows underneath stay quiet) but
-- can still be read as "disabled just pressed".
local function control(name: string): number
    return vise.joaat(name) :: number
end
local UP = { control("INPUT_CELLPHONE_UP"), control("INPUT_FRONTEND_UP"), control("INPUT_GAME_MENU_UP") }
local DOWN = { control("INPUT_CELLPHONE_DOWN"), control("INPUT_FRONTEND_DOWN"), control("INPUT_GAME_MENU_DOWN") }
local ACCEPT = { control("INPUT_CELLPHONE_SELECT"), control("INPUT_GAME_MENU_ACCEPT"), control("INPUT_FRONTEND_ACCEPT") }

local function pressed(list: { number }): boolean
    for _, c in list do
        local ok, hit = call("PAD::IS_DISABLED_CONTROL_JUST_PRESSED", "i32,u32->b", 0, c)
        if ok and hit then
            return true
        end
    end
    return false
end

local function hold(list: { number })
    for _, c in list do
        call("PAD::DISABLE_CONTROL_ACTION", "i32,u32,b->", 0, c, true)
    end
end

local function input_tick()
    hold(UP)
    hold(DOWN)
    hold(ACCEPT)
    if pressed(UP) then
        state.sel = (state.sel - 2) % #ITEMS + 1
    elseif pressed(DOWN) then
        state.sel = state.sel % #ITEMS + 1
    elseif pressed(ACCEPT) then
        pick(state.sel)
    end
end

local function paint()
    Phone.language(nil)
    Phone.rect(0, 0, W, H, BG, 1)
    Phone.line(40, 90, "ViceLyfe", "semibold", 46, WHITE, 1)
    Phone.line(40, 150, "Jobs", "regular", 26, GREY, 1)

    local y, rh, gap = 200, 120, 18
    for i, item in ITEMS do
        local on = i == state.sel
        Phone.round_rect(40, y, 610, rh, 28, if on then SEL else CARD, 1)
        if on then
            Phone.circle(72, y + rh / 2, 9, GREEN, 1)
        end
        Phone.line(100, y + rh * 0.36, item.name, "semibold", 36, WHITE, 1)
        Phone.line(100, y + rh * 0.72, item.hint, "regular", 22, GREY, 1)
        y += rh + gap
    end
    if state.note ~= "" and U.clock < state.note_until then
        Phone.line(40, 1130, state.note, "medium", 26, WHITE, 1)
    end
end

vise.on_tick(function(dt: number)
    U.clock += dt
    Phone.load()
    Phone.game_release()
    if not state.asked then
        setup_app()
    end
    focus_tick()
    phone_tick()
    if not state.open then
        Phone.detach()
        return
    end
    input_tick()
    local me = require("vise_helpers").player_ped()
    if me == nil or not Phone.frame(me, paint) then
        Phone.detach()
    end
end)

vise.on_unload(function()
    pcall(close_page)
    pcall(Phone.detach)
    pcall(Phone.game_release, true)
end)

log("loaded")
