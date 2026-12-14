# Book: এআই কীভাবে সিদ্ধান্ত নেয় (How AI Makes Decisions)

A book explaining how AI makes decisions to a general audience, mainly readers aged 14–18. The Bengali edition is finished and published. An English edition is planned but not started.

## Project Structure

Each language edition is a self-contained folder named by its language code. Only scripts, Vale rules, agents and CI are shared.

```
bn/                      Bengali edition (finished, published)
  book.toml              mdBook config for the website
  chapters/              the manuscript: SUMMARY.md, 00_title.md, NN_*.md, images/
  ebook/                 EPUB-only files: metadata.yaml, copyright.md, epub.css, fonts/,
                         chapter-label.lua, cover.jpg, art/ (image sources)
  site/                  website CSS/JS for this edition
  docs/                  style-guide.md, revision-spec.md
  wordlist.txt           accepted words for the Hunspell check
  এআই_…_Bengali.docx     legacy master manuscript, no longer the source
en/                      English edition (not started)
tools/                   shared scripts; build/render take the edition as their first argument
styles/Bangla/           Vale rules; .vale.ini maps bn/chapters/*.md to them
.claude/agents/          editor agents (written for the Bengali edition)
.github/workflows/       CI: builds and publishes every edition
book/                    build output (git-ignored)
```

- **Chapter numbers are the link between editions.** `NN_` in a filename means the same chapter in every language, so `bn/chapters/05_…md` and `en/chapters/05_…md` are a pair. Don't renumber one edition without the other.
- Filenames are part of the website URLs. Don't rename published chapter files.

## Bengali edition (`bn/`)

- Source of truth is the Markdown in `bn/chapters/`.
- **Read `bn/docs/style-guide.md` before writing or editing any chapter.** It defines the voice, terms and numerals. Revision history is in `bn/docs/revision-spec.md`.
- `tools/check.sh <file>` runs Vale + Hunspell bn_BD. A hook runs it after every edit to `bn/chapters/`. Add accepted words to `bn/wordlist.txt`.
- Editor agents in `.claude/agents/`: `beta-reader`, `line-editor`, `fact-checker` (all report-only).
- Website: every push to `main` publishes `bn/` to GitHub Pages via mdBook at https://muzahid59.github.io/books/how-ai-makes-decisions/. When a chapter is revised, delete its `> **খসড়া:** …` note.
- Ebook: `tools/build-epub.sh bn` builds `book/how-ai-makes-decisions/how-ai-makes-decisions.epub` with pandoc. Check it with `epubcheck`. CI builds it too, and the title page links to it.
- Images: each one is a hand-drawn HTML/SVG page in `bn/ebook/art/` sharing `art.css`. `tools/render-art.sh bn [name ...]` renders them with headless Chrome to `bn/chapters/images/*.png` (and `cover` to `bn/ebook/cover.jpg`). Every image in a chapter needs alt text in the chapter's language.
- Sources: `bn/chapters/13_সূত্র.md` (shown as "Reference") lists the source for every real claim, grouped by chapter. Add to it when a chapter gains a real fact.

## Adding the English edition (`en/`)

Not started. When it is:

1. Copy `bn/`'s skeleton (`book.toml`, `chapters/SUMMARY.md`, `ebook/`, `site/`) into `en/` and translate the language-specific parts. That includes `lang`, the title, the "অধ্যায়" pattern in `chapter-label.lua`, the "একটু ভাবো" match in `site/book.js`, and a Latin font in `ebook/fonts/` + `epub.css`.
2. Openers have no text, so their art files can be reused as they are. Diagrams have Bengali labels and need English copies in `en/ebook/art/`.
3. Give `en/book.toml` its own `build-dir`, e.g. `../book/how-ai-makes-decisions-en`, outside the Bengali one: mdBook clears its build-dir on every build. Add `./mdbook build en` and `tools/build-epub.sh en` to `.github/workflows/pages.yml`.
4. Write `en/docs/style-guide.md`. Add an English Vale style and a `[en/chapters/*.md]` section to `.vale.ini`. Make `tools/check.sh` pick the dictionary and word list by edition; today it is Bengali-only.
5. The agents assume the Bengali edition and reader. Make them edition-aware, or add English ones.

## Setup on a new machine

`brew install vale hunspell pandoc epubcheck`. Put `bn_BD.aff`/`bn_BD.dic` (GPL-2, from the "bn-BD spellchecker" Firefox add-on by Bangla Type Foundry) in `~/Library/Spelling/`.

## Skills

- `.agents/skills/doc-coauthoring/` — Structured workflow for co-authoring documentation (context gathering, refinement, reader testing)
- `.agents/skills/docx/` — Creating, reading, and editing `.docx` files (docx-js for creation, XML unpack/edit/repack for editing existing docs)
