# Prebuilt ViceLyfeBank.asi

`ViceLyfeBank.asi` is the Bank plugin of ViceLyfe 0.5.1, built from `bank/src` with `bank/build.sh` (llvm-mingw 20261202) on 2026-12-22. It is the plugin of ViceJobs 0.7.2 (by Picerus) with the names changed (files in `mods\scripts\vicelyfe\`, version 0.5.0); the payout code is unchanged. Put it in the `mods` folder next to `ViceMenu.asi`.

SHA-256: see `ViceLyfeBank.asi.sha256`. The plugin's own 27 file-protocol tests pass. To check it yourself, run `bank/build.sh` and compare `bank/build/ViceLyfeBank.asi` with this file; the build is reproducible.

The original ViceJobs plugin (`ViceJobsBank.asi`, 0.7.2, SHA-256 `97060d88d3697cb8f4aea95ad8b2e02fe1eef217446fe8a7f8b90bb423c96621`) was verified to build byte for byte from the same sources before the rename. ViceLyfe does not use it: it reads `scripts\vicejobs\`.
