--!strict
-- ViceLyfe phone test (VISE). Proves the path before the port: a ViceLyfe tile on the phone home screen that opens a
-- page with the same kind of rows as the ViceLyfe menu (links, choices, toggles, info). It does no jobs.
-- Based on VISE's own scripts/examples/phone_app_arcade.luau. Needs enable_overlay = true in vise.ini.
-- Untested in game. F9 opens/closes the page without the phone; Backspace or B goes back.
-- F10 calibrates where the page sits: arrows move the red frame, SHIFT+arrows resize it (pad: D-pad moves, LB+D-pad
-- resizes), F10 again (or A) saves it. The numbers go to the log and are kept between sessions.

local PhoneApp = require("phone_app")

local TAG = "ViceLyfe phone test: "
local app_id: number? = nil
local token = 0x56694C46 -- "ViLF", the token for overlay_set
local registered = false
local page = "main"

local CALLS = { "Any", "Critical accident", "ICU transfer", "Doctor transfer" }
local call_idx = if type(vise.storage.get("call_idx")) == "number" then math.clamp(math.floor(vise.storage.get("call_idx") :: number), 1, #CALLS) else 1
local saved_only = vise.storage.get("saved_only") == true

-- ---- where the page sits on the phone screen (normalised 0..1; VISE's default is for a 16:9 phone) ----
local rect = { x = 0.775, y = 0.445, w = 0.175, h = 0.485 }
do
    local sx, sy, sw, sh = vise.storage.get("rect_x"), vise.storage.get("rect_y"), vise.storage.get("rect_w"), vise.storage.get("rect_h")
    if type(sx) == "number" and type(sy) == "number" and type(sw) == "number" and type(sh) == "number" then
        rect = { x = sx, y = sy, w = sw, h = sh }
    end
end
local calibrating = false

local function apply_rect()
    rect.x = math.clamp(rect.x, 0, 0.98)
    rect.y = math.clamp(rect.y, 0, 0.98)
    rect.w = math.clamp(rect.w, 0.04, 1 - rect.x)
    rect.h = math.clamp(rect.h, 0.06, 1 - rect.y)
    PhoneApp.calibrate(rect.x, rect.y, rect.w, rect.h)
end
local function save_rect()
    vise.storage.set("rect_x", rect.x)
    vise.storage.set("rect_y", rect.y)
    vise.storage.set("rect_w", rect.w)
    vise.storage.set("rect_h", rect.h)
    vise.log(string.format(TAG .. "phone rect x=%.4f y=%.4f w=%.4f h=%.4f", rect.x, rect.y, rect.w, rect.h))
end

local function calibrate_tick()
    local step = 0.0012
    local resize = vise.input.is_down("SHIFT") or vise.input.pad_is_down("LB")
    local dx, dy = 0, 0
    if vise.input.is_down("LEFT") or vise.input.pad_is_down("DPAD_LEFT") then dx = -step end
    if vise.input.is_down("RIGHT") or vise.input.pad_is_down("DPAD_RIGHT") then dx = step end
    if vise.input.is_down("UP") or vise.input.pad_is_down("DPAD_UP") then dy = -step end
    if vise.input.is_down("DOWN") or vise.input.pad_is_down("DPAD_DOWN") then dy = step end
    if dx ~= 0 or dy ~= 0 then
        if resize then
            rect.w += dx
            rect.h += dy
        else
            rect.x += dx
            rect.y += dy
        end
        apply_rect()
    end
    if vise.input.just_pressed("F10") or vise.input.pad_just_pressed("A") then
        calibrating = false
        save_rect()
    end
end

local app: PhoneApp.AppInstance
local function show_main()
    page = "main"
    app:set_rows({
        { kind = "info", label = "Earned: $0" },
        { kind = "action", label = "Ambulance", detail = ">", on_select = function() vise.log(TAG .. "Ambulance") end },
        { kind = "action", label = "Air ambulance", detail = ">", on_select = function() page = "air" end },
        { kind = "action", label = "VIP transfers", detail = ">", on_select = function() vise.log(TAG .. "VIP transfers") end },
        { kind = "action", label = "Taxi", detail = ">", on_select = function() vise.log(TAG .. "Taxi") end },
        { kind = "action", label = "Tow truck", detail = ">", on_select = function() vise.log(TAG .. "Tow truck") end },
        { kind = "action", label = "Settings", detail = ">", on_select = function() vise.log(TAG .. "Settings") end },
        { kind = "info", label = "Horn N/L3: start, hold 3 s: stop" },
    })
end
local function show_air()
    app:set_rows({
        { kind = "header", label = "Air ambulance" },
        { kind = "action", label = "Spawn helicopter", on_select = function() vise.log(TAG .. "Spawn helicopter") end },
        { kind = "action", label = "Teleport to a helipad", on_select = function() vise.log(TAG .. "Teleport to a helipad") end },
        { kind = "choice", label = "Call type", choices = CALLS, value = call_idx, on_change = function(v: any)
            call_idx = math.clamp(math.floor(v :: number), 1, #CALLS)
            vise.storage.set("call_idx", call_idx)
        end },
        { kind = "toggle", label = "Saved accident locations only", value = saved_only, on_change = function(v: any)
            saved_only = v == true
            vise.storage.set("saved_only", saved_only)
        end },
    })
end

local function close_app()
    app.visible = false
    if type(vise.gameui) == "table" and type(vise.gameui.phone) == "table" then
        vise.gameui.phone.overlay_set(token, false)
    end
end

app = PhoneApp.create_app({
    id = "vicelyfe",
    title = "ViceLyfe",
    subtitle = "phone test",
    rows = {},
    on_back = function()
        if page ~= "main" then
            show_main()
        else
            close_app()
        end
    end,
})
show_main()

local function open_app()
    page = "main"
    show_main()
    app.visible = true
    if type(vise.gameui) == "table" and type(vise.gameui.phone) == "table" then
        vise.gameui.phone.overlay_set(token, true, "ViceLyfe")
    end
end

local last_page = "main"
vise.on_tick(function(_dt: number)
    if not registered and type(vise.gameui) == "table" and vise.gameui.available() then
        registered = true
        apply_rect()
        local key = vise.gameui.picture_load("examples/ui_kit_examples/icon_star.png")
        if type(key) == "string" then
            local id, why = vise.gameui.phone.app_add("vicelyfe", "ViceLyfe", key)
            if type(id) == "number" then
                app_id = id
                vise.log(TAG .. "tile added, id " .. tostring(id))
            else
                vise.log(TAG .. "tile not added: " .. tostring(why))
            end
        else
            vise.log(TAG .. "icon not loaded: " .. tostring(key))
        end
    end

    if app_id ~= nil and type(vise.gameui) == "table" then
        local launched = vise.gameui.phone.app_poll(app_id)
        if type(launched) == "number" and launched > 0 then
            open_app()
        end
    end

    if vise.input.just_pressed("F10") and not calibrating then
        calibrating = true
        if not app.visible then open_app() end
        apply_rect()
    end

    if vise.input.just_pressed("F9") then
        if app.visible then close_app() else open_app() end
    end

    if app.visible then
        if page ~= last_page then
            last_page = page
            if page == "air" then show_air() else show_main() end
        end
        if calibrating then calibrate_tick() else app:handle_input() end
    end
end)

vise.ui.on_hud(function()
    if app.visible then
        app:draw()
        if calibrating then
            local vw, vh = vise.ui.viewport_size()
            vise.ui.draw_rect_outline(rect.x * vw, rect.y * vh, rect.w * vw, rect.h * vh, 1.0, 0.16, 0.24, 1.0, 0, 2)
            vise.ui.draw_text(rect.x * vw, math.max(4, rect.y * vh - 22), string.format("x %.3f  y %.3f  w %.3f  h %.3f", rect.x, rect.y, rect.w, rect.h), 1.0, 1.0, 1.0, 1.0)
            vise.ui.draw_text(rect.x * vw, math.max(4, rect.y * vh - 40), "arrows move, SHIFT+arrows resize, F10 saves", 1.0, 0.8, 0.3, 1.0)
        end
    end
end)

vise.on_unload(function()
    if app_id ~= nil and type(vise.gameui) == "table" and type(vise.gameui.phone) == "table" then
        vise.gameui.phone.app_remove(app_id)
        vise.gameui.phone.overlay_set(token, false)
    end
end)
