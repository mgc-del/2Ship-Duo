#!/bin/bash
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
dest=${1:-"$root/local/source"}
if [[ -e "$dest" || -L "$dest" ]]; then
  echo "Destination already exists. Choose a new folder to protect your work." >&2
  exit 2
fi
mkdir -p "$dest"
cd "$dest"
git init -q
git remote add origin https://github.com/linkzenic/2ship2harkinian-Ports.git
git fetch --depth=1 origin 39de97efda41e123044d74546795a1d655ead285
git -c advice.detachedHead=false checkout --detach FETCH_HEAD
test "$(git rev-parse HEAD)" = "39de97efda41e123044d74546795a1d655ead285"
git submodule update --init --recursive
test "$(git -C libultraship rev-parse HEAD)" = "36f25dcb091df777d677faf35b04e84ae957ccdf"
git -C libultraship apply --check "$root/libultraship.patch"
git -C libultraship apply "$root/libultraship.patch"
git apply --check "$root/duo.patch"
git apply "$root/duo.patch"
cp "$root/Icon.png" mm/ios/Assets.xcassets/AppIcon.appiconset/AppIcon.png
sed -i '' "/<key>CFBundleDisplayName<\/key>/{n;s|<string>.*</string>|<string>Majora's Mask</string>|;}" mm/ios/Info.plist.in
grep -Fq "<string>Majora's Mask</string>" mm/ios/Info.plist.in
printf 'Patched source ready in %s\n' "$PWD"
