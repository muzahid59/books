#!/bin/sh
# Build one edition's EPUB from <lang>/chapters/ in SUMMARY.md order (title page comes from <lang>/ebook/metadata.yaml).
# Usage: tools/build-epub.sh <lang>   e.g. tools/build-epub.sh bn
# The EPUB lands in the edition's mdBook build-dir (from <lang>/book.toml), named after that folder.
set -e
cd "$(dirname "$0")/.."
lang=${1:?usage: tools/build-epub.sh <lang>}
site=$(sed -n 's|^build-dir = "\.\./\(.*\)"|\1|p' "$lang/book.toml")
out=$site/$(basename "$site").epub
mkdir -p "$site"
chapters=$(grep -o '([^)]*\.md)' "$lang/chapters/SUMMARY.md" | tr -d '()' | grep -v '^00_title.md$' | sed "s|^|$lang/chapters/|")
cover=""
[ -f "$lang/ebook/cover.jpg" ] && cover="--epub-cover-image=$lang/ebook/cover.jpg"
fonts=$(for f in "$lang"/ebook/fonts/*.ttf; do if [ -f "$f" ]; then echo "--epub-embed-font=$f"; fi; done)
IFS='
'
pandoc "$lang/ebook/copyright.md" $chapters $cover $fonts \
  --metadata-file="$lang/ebook/metadata.yaml" \
  --css="$lang/ebook/epub.css" \
  --lua-filter="$lang/ebook/chapter-label.lua" \
  --resource-path="$lang/chapters" \
  --split-level=1 --toc --toc-depth=1 \
  -o "$out"
echo "$out"
