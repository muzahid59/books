# Book: এআই কীভাবে সিদ্ধান্ত নেয় (How AI Makes Decisions)

A book explaining how AI makes decisions to a general audience, mainly readers aged 14–18. Both editions are published: Bengali is finished, and English went live on 31 Dec 2026 with its own art. The author has approved the English introduction and Chapters 1–11, but not yet the glossary or references.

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
en/                      English edition (published), same layout as bn/
tools/                   shared scripts; build/render take the edition as their first argument
styles/                  Vale rules (Bangla/, English/); .vale.ini maps each edition's chapters to them
.claude/agents/          editor agents (en-* are for the English edition)
.github/workflows/       CI: builds and publishes bn/ and en/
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

## English edition (`en/`)

- Source of truth is the Markdown in `en/chapters/`. **Read `en/docs/style-guide.md` before writing or editing any chapter.** Decisions and chapter status are in `en/docs/adaptation-spec.md`.
- `tools/check.sh <file>` runs Vale, including its spelling check. The hook runs it after every edit to `en/chapters/`.
- Editor agents: `en-beta-reader`, `en-line-editor`, and the shared `fact-checker`.
- Build locally with `mdbook build en`, then `tools/build-epub.sh en`. Keep that order: mdBook clears `book/how-ai-makes-decisions-en/`, where the ebook also goes.
- Ebook: going on sale on Kindle, so CI doesn't build it and the website doesn't link to it. Don't add a free download back. The store listing and the facts to recheck before each upload are in `en/docs/kindle-listing.md`.
- Art: its own set, not shared with `bn/`. Rules are in the style guide's **Art** section. Each image is a page in `en/ebook/art/` using `art.css` and the shared drawings in `parts.svg` (Max, the door, the bus). Render with `tools/render-art.sh en [name ...]`. `[Insert diagram: …]` still works as a placeholder for a missing image: the website shows "Image coming" and the ebook leaves it out.
- Website: every push to `main` publishes this edition too, at https://muzahid59.github.io/books/how-ai-makes-decisions-en/. The site's front page still redirects to the Bengali edition.

## Setup on a new machine

`brew install mdbook vale hunspell pandoc epubcheck`. Put `bn_BD.aff`/`bn_BD.dic` (GPL-2, from the "bn-BD spellchecker" Firefox add-on by Bangla Type Foundry) in `~/Library/Spelling/`.

## Skills

- `.agents/skills/doc-coauthoring/` — Structured workflow for co-authoring documentation (context gathering, refinement, reader testing)
- `.agents/skills/docx/` — Creating, reading, and editing `.docx` files (docx-js for creation, XML unpack/edit/repack for editing existing docs)
