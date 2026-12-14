#!/bin/sh
# Build the EPUB from chapters-md/ in SUMMARY.md order (title page comes from ebook/metadata.yaml).
set -e
cd "$(dirname "$0")/.."
out=book/how-ai-makes-decisions/how-ai-makes-decisions.epub
mkdir -p "$(dirname "$out")"
chapters=$(grep -o '([^)]*\.md)' chapters-md/SUMMARY.md | tr -d '()' | grep -v '^00_title.md$' | sed 's|^|chapters-md/|')
cover=""
[ -f ebook/cover.jpg ] && cover="--epub-cover-image=ebook/cover.jpg"
IFS='
'
pandoc ebook/copyright.md $chapters $cover \
  --metadata-file=ebook/metadata.yaml \
  --css=ebook/epub.css \
  --epub-embed-font=ebook/fonts/NotoSerifBengali-Regular.ttf \
  --epub-embed-font=ebook/fonts/NotoSerifBengali-Bold.ttf \
  --lua-filter=ebook/chapter-label.lua \
  --resource-path=chapters-md \
  --split-level=1 --toc --toc-depth=1 \
  -o "$out"
echo "$out"
