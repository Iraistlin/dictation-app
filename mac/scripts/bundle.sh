#!/bin/bash
# Puts Nook.app together and signs it.
# Usage: bundle.sh <swift binary> <engine dir> <build number> <out dir> [text model engine dir] [music reader dir]
# Signing uses the self-signed certificate in mac/signing so that every build
# has the same identity, and macOS keeps the Microphone and Accessibility
# permissions across updates.
set -euo pipefail
BIN=$1
ENGINE=$2
BUILD_NO=$3
OUT=$4
LLM=${5:-}
MRA=${6:-}
HERE=$(cd "$(dirname "$0")/.." && pwd)
APP="$OUT/Nook.app"

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Frameworks" "$APP/Contents/Resources"
cp "$BIN" "$APP/Contents/MacOS/Dictation"
cp "$ENGINE"/*.dylib "$APP/Contents/Frameworks/"
# The speech engine's graphics code, compiled ahead of time (see build-engine.sh).
cp "$ENGINE"/*.metallib "$APP/Contents/Resources/"
if [ -n "$LLM" ]; then
  mkdir -p "$APP/Contents/Frameworks/llm"
  cp "$LLM"/*.dylib "$APP/Contents/Frameworks/llm/"
fi
# The music reader: a small framework the system's Perl loads, its script, and its license.
if [ -n "$MRA" ]; then
  cp -R "$MRA/MediaRemoteAdapter.framework" "$APP/Contents/Frameworks/"
  cp "$MRA/mediaremote-adapter.pl" "$APP/Contents/Resources/"
  cp "$MRA/LICENSE" "$APP/Contents/Resources/mediaremote-adapter-LICENSE.txt"
fi
# Theme wallpapers and the pixel font (Themes/Theme.swift).
cp -R "$HERE/Support/Themes" "$APP/Contents/Resources/Themes"
sed "s/__BUILD__/$BUILD_NO/" "$HERE/Support/Info.plist" > "$APP/Contents/Info.plist"
plutil -lint "$APP/Contents/Info.plist"

# App icon from the 1024 px PNG.
ICONSET=$(mktemp -d)/AppIcon.iconset
mkdir -p "$ICONSET"
for s in 16 32 128 256 512; do
  sips -z $s $s "$HERE/Support/AppIcon.png" --out "$ICONSET/icon_${s}x${s}.png" >/dev/null
  sips -z $((s*2)) $((s*2)) "$HERE/Support/AppIcon.png" --out "$ICONSET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"

# A throwaway keychain holding the signing certificate.
KC="$RUNNER_TEMP/dictation-signing.keychain-db"
KCPASS=$(uuidgen)
security create-keychain -p "$KCPASS" "$KC"
security set-keychain-settings -lut 3600 "$KC"
security unlock-keychain -p "$KCPASS" "$KC"
# The key comes from the repo's Actions secrets SIGNING_P12_BASE64 and
# SIGNING_P12_PASSWORD (made once with scripts/make-signing-key.sh), but only when
# NOOK_SIGN_WITH_NEW_KEY=1: moving to the new key means a one-time manual install
# and allowing Microphone and Accessibility again, so it waits for Zach's yes.
# Until then the old public key in signing/ is used, with a warning.
P12_B64=$(printf '%s' "${SIGNING_P12_BASE64:-}" | tr -d '[:space:]')
if [ "${NOOK_SIGN_WITH_NEW_KEY:-}" = 1 ] && [ -n "$P12_B64" ] && [ -n "${SIGNING_P12_PASSWORD:-}" ]; then
  P12="$RUNNER_TEMP/nook-signing.p12"
  printf '%s' "$P12_B64" | base64 --decode > "$P12"
  security import "$P12" -k "$KC" -P "$SIGNING_P12_PASSWORD" -T /usr/bin/codesign
  rm -f "$P12"
else
  echo "::warning::Signing with the old public key in mac/signing; the new key waits for NOOK_SIGN_WITH_NEW_KEY=1."
  security import "$HERE/signing/dictation-selfsigned.p12" -k "$KC" -P dictation -T /usr/bin/codesign
fi
security set-key-partition-list -S apple-tool:,apple: -s -k "$KCPASS" "$KC" >/dev/null
security list-keychains -d user -s "$KC" $(security list-keychains -d user | tr -d '"')
IDENTITY=$(security find-identity -p codesigning "$KC" | awk '/Nook Signing|Dictation Self-Signed/ {print $2; exit}')
test -n "$IDENTITY"
echo "Signing with $IDENTITY"

for f in "$APP"/Contents/Frameworks/*.dylib "$APP"/Contents/Frameworks/llm/*.dylib; do
  [ -f "$f" ] || continue
  codesign --force --timestamp=none --sign "$IDENTITY" --keychain "$KC" "$f"
done
if [ -d "$APP/Contents/Frameworks/MediaRemoteAdapter.framework" ]; then
  codesign --force --timestamp=none --sign "$IDENTITY" --keychain "$KC" "$APP/Contents/Frameworks/MediaRemoteAdapter.framework"
fi
codesign --force --timestamp=none --sign "$IDENTITY" --keychain "$KC" --identifier app.dictation.mac "$APP"
codesign --verify --deep --strict --verbose=2 "$APP"
codesign -d -r- "$APP"

security delete-keychain "$KC" || true

(cd "$OUT" && ditto -c -k --sequesterRsrc --keepParent Nook.app "Nook-mac-$BUILD_NO.zip")
ls -la "$OUT"
