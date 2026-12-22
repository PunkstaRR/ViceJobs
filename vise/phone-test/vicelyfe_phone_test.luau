--!strict
-- ViceLyfe phone test (VISE). Proves the path before the port: a ViceLyfe tile on the phone home screen that opens a
-- page with the same kind of rows as the ViceLyfe menu (links, choices, toggles, info). It does no jobs.
-- Based on VISE's own scripts/examples/phone_app_arcade.luau. Needs enable_overlay = true in vise.ini.
-- Untested in game. F9 opens/closes the page without the phone; Backspace or B goes back.

local PhoneApp = require("phone_app")

local TAG = "ViceLyfe phone test: "
local app_id: number? = nil
local token = 0x56694C46 -- "ViLF", the token for overlay_set
local registered = false
local page = "main"

local CALLS = { "Any", "Critical accident", "ICU transfer", "Doctor transfer" }
local call_idx = if type(vise.storage.get("call_idx")) == "number" then math.clamp(math.floor(vise.storage.get("call_idx") :: number), 1, #CALLS) else 1
local saved_only = vise.storage.get("saved_only") == true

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

    if vise.input.just_pressed("F9") then
        if app.visible then close_app() else open_app() end
    end

    if app.visible then
        if page ~= last_page then
            last_page = page
            if page == "air" then show_air() else show_main() end
        end
        app:handle_input()
    end
end)

vise.ui.on_hud(function()
    if app.visible then
        app:draw()
    end
end)

vise.on_unload(function()
    if app_id ~= nil and type(vise.gameui) == "table" and type(vise.gameui.phone) == "table" then
        vise.gameui.phone.app_remove(app_id)
        vise.gameui.phone.overlay_set(token, false)
    end
end)
