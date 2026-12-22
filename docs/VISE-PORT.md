# ViceLyfe on VISE: findings and plan

Status: research only, no port code yet. Sources: VISE repository (letilav0/VISE, MIT) docs and `sdk/luau/vise.d.luau`, read on 2026-12-22; the phone mod DLL the maintainer supplied (strings only).

## What VISE gives us
- Hot-reloaded **Luau** scripts in `scripts/` (not Lua 5.4: Luau has no `//`, bit operators, `string.pack`, `math.type`; typed `buffer` instead).
- **Phone apps**: `GameUI.phone.app{id, label, icon_path, on_open}` adds a tile to the iFruit home screen (up to 32), `scripts/lib/phone_app.luau` `PhoneApp.create_app{title, rows = {action | toggle | choice | header | info}}` draws a native-styled page with keyboard/gamepad navigation inside the phone rect, `PhoneApp.create_canvas` is a live RGBA canvas. These rows map directly onto our `vh.page` model (action, choice, info, link).
- **Money**: `VISE::_ADD_CASH` with the BuckMe (bank) or wallet pathset pays the player directly: no `ViceLyfeBank.asi` and no bank_*.txt protocol.
- Natives by name or hash: `vise.native.call(name, "sig", ...)` on a script tick; `vise.spawn`, `vise.storage` (key/value), `vise.events`, `vise.time`, `vise.input`.
- A ViceHook bridge for `.asi` plugins (not for ViceMenu Lua mods).

## What ViceLyfe uses from ViceHook (mod/main.lua, 5,495 lines)
`vh.log` 103, `vh.ticks` 39, `vh.read_file` 19, `vh.buffer` 17, `vh.find_model` 14, `vh.page` 11, `vh.model_key` 11, `vh.model_name` 9, `vh.mem_read` 9, `vh.write_file` 8, `vh.vehicle_parts` 7, `vh.spawn_vehicle` 5, `vh.spawn_ped` 5, `vh.session` 5, `vh.notify` 5, `vh.version` 3, `vh.hotkey` 3, `vh.add_part` 3, `vh.on_frame` 1, `vh.native` 1, `vh.api` 1; about 30 native calls. Lua 5.4-only constructs: 4 floor divisions, 11 bit operations, 13 `math.type`/`tointeger`, 4 `string.pack`/`utf8`.

## Hard parts
1. **No file I/O in Luau.** Data files (places, nogo, helipads, VIP helipads, 13 language files, freight) become Luau modules; the save moves to `vise.storage`; the Bank and effects file protocols to the plugin disappear (money through `_ADD_CASH`, banners through VISE's own HUD calls, which still have to be mapped).
2. **Shape tests and memory reads** (`vh.buffer`, `vh.mem_read`) behind the helipad and scene checks: need the VISE equivalents (natives with `buffer`), to be proven in game.
3. **Vehicle parts, model keys and spawning** (`vh.find_model`, `vh.vehicle_parts`, `vh.add_part`): VISE has its own spawn natives; part and livery handling differs.
4. **Phone UI** is script-heap writing in VISE (its docs say the first versions were not run in game): crash risk, so the phone page ships behind a switch.
5. Automated tests need a Luau runtime and a fake `vise` table: not built yet.

## Plan (separate VISE build, ViceHook build stays on main)
1. Phone app shell: a ViceLyfe tile that opens pages mirroring the menu (Air ambulance, VIP transfers, Taxi, Tow truck, Settings, Recent jobs, Diagnostics), with the job logic still stubbed.
2. A `vh` adapter (`vise/vh_adapter.luau`) over the VISE API for the 21 functions above, and a Luau conversion of `main.lua` (mechanical for the syntax items; the 5,495 lines otherwise stay as they are).
3. Data modules and storage replace the files; money through `_ADD_CASH`.
4. In-game checks one feature at a time: spawn helicopter, teleport to helipad, pad clearing, scenes, VIP transfer, payout.

## Update: Ober Driver technique (phone-app)
`vise/phone-app/` replaces the flat F10-calibrated overlay: a Settings-clone tile plus a page drawn into a render
target linked to the hand-held phone (technique from Ober Driver, MIT). Taxi is left to Ober Driver.
