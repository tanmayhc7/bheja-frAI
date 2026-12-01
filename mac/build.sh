#!/usr/bin/env bash
# Builds the friends edition Mac app (no Capstone phase) from ../index.html.
# Usage: bash mac/build.sh [workdir]   Output: <workdir>/dist/*.zip
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
WORK="${1:-$HERE/_build}"
EV=45.5.0
mkdir -p "$WORK/app/site"
cp "$HERE/package.json" "$HERE/main.js" "$WORK/app/"
# Turn on the friends edition, then copy the page and its media.
python3 - "$ROOT/index.html" "$WORK/app/site/index.html" <<'PY'
import sys
s=open(sys.argv[1],encoding='utf-8').read()
i=s.index('<script')
s=s[:i]+"<script>window.EDITION='friends';window.PLATFORM='mac';</script>\n"+s[i:]
open(sys.argv[2],'w',encoding='utf-8').write(s)
PY
for f in "$ROOT"/*.mp4 "$ROOT"/*.png "$ROOT"/*.jpg "$ROOT"/media; do [ -e "$f" ] && cp -r "$f" "$WORK/app/site/" || true; done
if [[ ! -f "$WORK/icon.icns" || "$HERE/brand-icon.png" -nt "$WORK/icon.icns" || "$HERE/make-icon.py" -nt "$WORK/icon.icns" ]]; then
  python3 "$HERE/make-icon.py" "$WORK"
fi
cd "$WORK"
[ -d node_modules ] || { cp "$HERE/package.json" .; npm install --no-audit --no-fund; }
APP_VERSION="$(node -p 'require("./app/package.json").version')"
for arch in arm64 x64; do
  npx @electron/packager app "bheja frAI" --platform=darwin --arch=$arch --electron-version=$EV \
    --icon=icon.icns --app-version="$APP_VERSION" --build-version="$APP_VERSION" --app-bundle-id=com.tanmayhc7.bhejafrai --out=dist --overwrite --prune=false
  APP="dist/bheja frAI-darwin-$arch/bheja frAI.app"
  if command -v rcodesign >/dev/null; then rcodesign sign "$APP"
  elif command -v codesign >/dev/null; then codesign --force --deep --sign - "$APP"
  else echo "No signer found: apps left unsigned (README has the friend-side fix)"; fi
  (cd dist && rm -f "bheja-frAI-mac-$arch.zip" && zip -qr -y "bheja-frAI-mac-$arch.zip" "bheja frAI-darwin-$arch")
done
ls -lh dist/*.zip
