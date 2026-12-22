# ViceLyfe phone app (VISE) - milestone 1, untested in game

A ViceLyfe tile on the phone's home screen. It opens a page drawn **into the phone in your hand**
(not an overlay), listing: Air ambulance, VIP transfers, Tow truck, Earnings, Settings.
Up/Down moves, Accept picks, the phone's back button leaves. A pick only shows a note and logs it;
the jobs are not ported yet. Taxi is left to Ober Driver.

## Install (needs VISE 0.9.5+, game build 1.0.2.1)
Copy the contents of `scripts/` into VISE's `scripts/` folder (so `vicelyfe.luau`, `lib/lyfe_*.luau`, `media/lyfe_*.png`).
Do not run it together with the earlier `vicelyfe_phone_test.luau`.

## What to send back
1. Does a ViceLyfe tile show, and does it open to a page on the phone screen?
2. Do Up/Down move the highlight and does Accept show a note?
3. The lines starting `vicelyfe:` from VISE's log.

## Credit
The tile/Settings-clone/render-target technique and the drawing layer (`lib/lyfe_*.luau`, `media/lyfe_*.png`)
come from Ober Driver by armaku (MIT, see `OBER-LICENSE.txt`), who credit Sylvester404's VICEHUSTLING.
Fonts: Inter and Noto Sans CJK, licences in `scripts/media/`.
