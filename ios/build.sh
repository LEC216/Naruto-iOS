#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export LC_ALL=en_US.UTF-8
src="Payload/忍者生存战.app"
out="忍界生存战.ipa"
tmp=$(mktemp -d "./.build.XXXXXXXX")
trap 'rm -rf "$tmp"' EXIT
app="$tmp/$src"
plist="$src/Info.plist"

for name in index.html core.js render.js main.js; do
  test -s "$src/www/$name" || { echo "Missing www/$name" >&2; exit 1; }
done
for name in core.js render.js main.js assets icons; do
  diff -qr "../web/$name" "$src/www/$name"
done
plutil -lint "$plist"
for pair in CFBundleShortVersionString=3.7.2 CFBundleVersion=372 MinimumOSVersion=14.0 UILaunchStoryboardName=LaunchScreen CFBundleIdentifier=com.naruto.survival.ios; do
  [[ "$(/usr/libexec/PlistBuddy -c "Print :${pair%=*}" "$plist")" == "${pair#*=}" ]] || { echo "Expected $pair" >&2; exit 1; }
done
exe=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$plist")
[[ "$exe" == 忍界生存战 ]]
mkdir -p "$app"
cp "$plist" "$src"/AppIcon*.png "$app/"
cp -R "$src/www" "$app/"
sdk=$(xcrun --sdk iphoneos --show-sdk-path)
xcrun --sdk iphoneos clang -isysroot "$sdk" -arch arm64 -fobjc-arc \
  -miphoneos-version-min=14.0 -framework Foundation -framework UIKit -framework WebKit \
  "$src/main.m" -o "$app/$exe"
xcrun --sdk iphoneos ibtool --minimum-deployment-target 14.0 \
  --target-device iphone --target-device ipad \
  --compile "$app/LaunchScreen.storyboardc" "$src/LaunchScreen.storyboard"

# Some linkers insert an ad hoc signature.
if codesign -d "$app/$exe" 2>/dev/null; then
  codesign --remove-signature "$app/$exe"
fi
ditto -c -k --norsrc --keepParent "$tmp/Payload" "$tmp/test.zip"
unzip -tq "$tmp/test.zip"
ditto -x -k "$tmp/test.zip" "$tmp/check"
diff -qr "$tmp/Payload" "$tmp/check/Payload"
checked="$tmp/check/$src"
bin="$checked/$exe"
test -x "$bin"
test -s "$checked/LaunchScreen.storyboardc/Info.plist"
test ! -e "$checked/_CodeSignature"
test ! -e "$checked/embedded.mobileprovision"
[[ "$(xcrun lipo -archs "$bin")" == arm64 ]]
xcrun vtool -show-build "$bin" > "$tmp/build"
grep -E 'platform +IOS$' "$tmp/build"
grep -E 'minos +14\.0(\.0)?$' "$tmp/build"
xcrun otool -l "$bin" > "$tmp/load"
if grep -q LC_CODE_SIGNATURE "$tmp/load"; then
  echo "Unexpected signature" >&2
  exit 1
fi
mv -f "$tmp/test.zip" "$out"
shasum -a 256 "$out"
