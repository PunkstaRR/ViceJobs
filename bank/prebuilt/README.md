# Prebuilt ViceJobsBank.asi

`ViceJobsBank.asi` here is the Bank plugin from the original ViceJobs 0.7.2 release (it reports its version as 0.7.2). It is unchanged by ViceJobs 0.7.4.x. Put it in the `mods` folder next to `ViceMenu.asi`.

SHA-256: see `ViceJobsBank.asi.sha256`.

Rebuilt from `bank/src` with `bank/build.sh` (llvm-mingw 20261202) on 2026-12-22, the result is byte for byte identical to this file (same SHA-256), and the plugin's own 27 file-protocol tests pass. To check it yourself, run `bank/build.sh` and compare `bank/build/ViceJobsBank.asi` with this file.
