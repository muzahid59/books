#!/bin/sh
# Render <lang>/ebook/art/*.html to PNG (<lang>/chapters/images/) and the cover to <lang>/ebook/cover.jpg, using headless Chrome.
# Usage: tools/render-art.sh <lang> [name ...]   (names without .html; default: all)
set -e
cd "$(dirname "$0")/.."
lang=${1:?usage: tools/render-art.sh <lang> [name ...]}
shift
chrome="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
python3 -m http.server 8765 --bind 127.0.0.1 --directory "$lang/ebook" >/dev/null 2>&1 &
server=$!
trap 'kill $server' EXIT
sleep 1
names=${*:-$(ls "$lang"/ebook/art/*.html | xargs -n1 basename | sed 's/\.html$//')}
for n in $names; do
  size=$(grep -o 'width: [0-9]*px; height: [0-9]*px' "$lang/ebook/art/$n.html" | tr -dc '0-9 ' | awk '{print $1","$2}')
  out="$PWD/$lang/chapters/images/$n.png"; [ "$n" = cover ] && out=/tmp/cover.png
  "$chrome" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size="$size" --virtual-time-budget=5000 --screenshot="$out" \
    "http://127.0.0.1:8765/art/$n.html" >/dev/null 2>&1
  [ "$n" = cover ] && sips -s format jpeg -s formatOptions 90 /tmp/cover.png --out "$lang/ebook/cover.jpg" >/dev/null
  echo "$n -> $out ($size)"
done
