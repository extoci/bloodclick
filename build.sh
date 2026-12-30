#!/bin/sh
# Builds Bloodclick.app. Needs Blood 0.0.26 and Clang.
# SIGN_ID="Apple Development: ..." ./build.sh signs it as you, so macOS keeps the Accessibility
# permission after a rebuild. Without it, every changed build has to be allowed again.
set -eu
cd "$(dirname "$0")"
mkdir -p build
blood build bloodclick.main --release --opt z --lto full -o build/bloodclick
app=Bloodclick.app
rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp Info.plist "$app/Contents/"
cp icon/AppIcon.icns "$app/Contents/Resources/"
cp build/bloodclick "$app/Contents/MacOS/Bloodclick"
rm -r build
codesign --force --options runtime --sign "${SIGN_ID:--}" "$app"
