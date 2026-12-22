#!/usr/bin/env bash
# Builds the installer package ViceJobs-<version>-installer.zip (the default download):
#   ViceJobs-<version>/{Install ViceJobs.bat, install-vicejobs.ps1, vicejobs-<version>.zip, ViceJobsBank.asi, README.md, NOTICE.md, LICENSE}
# Run from the repository root: tools/make_installer.sh [outdir]
set -euo pipefail
cd "$(dirname "$0")/.."
ver="$(sed -n 's/^version *= *//p' mod/manifest.ini | tr -d '\r ')"
out="${1:-dist}"; w="$out/ViceJobs-$ver"
rm -rf "$w"; mkdir -p "$w" "$out/pkg/scripts/vicejobs"
cp mod/* README.md CHANGELOG.md LICENSE NOTICE.md "$out/pkg/scripts/vicejobs/"
(cd "$out/pkg" && rm -f "../vicejobs-$ver.zip" && zip -qr "../vicejobs-$ver.zip" scripts)
cp "$out/vicejobs-$ver.zip" "$w/"
cp installer/* "$w/"
cp bank/prebuilt/ViceJobsBank.asi README.md NOTICE.md LICENSE "$w/"
(cd "$out" && rm -f "ViceJobs-$ver-installer.zip" && zip -qr "ViceJobs-$ver-installer.zip" "ViceJobs-$ver")
rm -rf "$out/pkg"
echo "Built $out/ViceJobs-$ver-installer.zip and $out/vicejobs-$ver.zip"
