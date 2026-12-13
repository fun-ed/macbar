#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

APP="build/macbar.app"
OUT="dist"
DMG="macbar-0.3.2-arm64.dmg"

if [[ ! -d "$APP" ]]; then
    echo "App directory missing: $APP. Run ./Scripts/make-app.sh first." >&2
    exit 1
fi

mkdir -p "$OUT"
STAGING="$(mktemp -d "$OUT/.macbar-dmg.XXXXXX")"
trap 'rm -rf "$STAGING"' EXIT

PAYLOAD="$STAGING/payload"
IMAGE="$STAGING/$DMG"
mkdir "$PAYLOAD"
cp -R "$APP" "$PAYLOAD/"
ln -s /Applications "$PAYLOAD/Applications"
hdiutil create -volname macbar -srcfolder "$PAYLOAD" -format UDZO -quiet "$IMAGE"
mv -f "$IMAGE" "$OUT/"
echo "DMG ready: $OUT/$DMG"
