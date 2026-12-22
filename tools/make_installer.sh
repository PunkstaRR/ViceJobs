#!/usr/bin/env bash
# Builds the installer package ViceLyfe-<version>-installer.zip (the default download):
#   ViceLyfe-<version>/{Install ViceLyfe.bat, install-vicelyfe.ps1, vicelyfe-<version>.zip, ViceLyfeBank.asi, README.md, NOTICE.md, LICENSE}
# Run from the repository root: tools/make_installer.sh [outdir]
set -euo pipefail
cd "$(dirname "$0")/.."
ver="$(sed -n 's/^version *= *//p' mod/manifest.ini | tr -d '\r ')"
out="${1:-dist}"; w="$out/ViceLyfe-$ver"
rm -rf "$w"; mkdir -p "$w" "$out/pkg/scripts/vicelyfe"
cp mod/* README.md CHANGELOG.md LICENSE NOTICE.md "$out/pkg/scripts/vicelyfe/"
(cd "$out/pkg" && rm -f "../vicelyfe-$ver.zip" && zip -qr "../vicelyfe-$ver.zip" scripts)
cp "$out/vicelyfe-$ver.zip" "$w/"
cp installer/* "$w/"
cp bank/prebuilt/ViceLyfeBank.asi README.md NOTICE.md LICENSE "$w/"
(cd "$out" && rm -f "ViceLyfe-$ver-installer.zip" && zip -qr "ViceLyfe-$ver-installer.zip" "ViceLyfe-$ver")
rm -rf "$out/pkg"
echo "Built $out/ViceLyfe-$ver-installer.zip and $out/vicelyfe-$ver.zip"
