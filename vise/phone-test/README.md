# ViceLyfe phone test (VISE)

Not the mod: a test that a ViceLyfe tile can sit on the phone and open a page with ViceLyfe-style rows (info, links, a choice, a toggle). It does no jobs.

1. In VISE's `vise.ini` set `enable_overlay = true`.
2. Copy `vicelyfe_phone_test.luau` into VISE's `scripts` folder (VISE hot-reloads it).
3. Open the phone: a ViceLyfe tile (star icon) should be on the home screen. Open it. F9 opens or closes the page without the phone. Backspace or B goes back.
4. If the page sits outside the phone screen, press **F10** (with the phone open): a red frame shows where the page is drawn. Arrow keys move it onto the phone screen, SHIFT+arrows resize it (pad: D-pad moves, LB+D-pad resizes), F10 or A saves. It is kept between sessions and written to the log as `phone rect x= y= w= h=`. Send me those four numbers and I will build them in as the default.
5. Send `vise.log` lines starting `ViceLyfe phone test:` (tile added or why not) and a screenshot.

Untested in game. It uses VISE's own `phone_app.luau` library and follows its `phone_app_arcade.luau` example. Do not run it together with VISE's arcade example.
