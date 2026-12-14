# Book Draft: এআই কীভাবে সিদ্ধান্ত নেয় (How AI Makes Decisions)

A Bengali-language book explaining AI decision-making concepts to a general audience.

## Project Structure

- `এআই_কীভাবে_সিদ্ধান্ত_নেয়_Bengali.docx` — Master manuscript (all chapters combined)
- `chapters-md/` — Chapter Markdown files (the working source)

## Document Format

- Source of truth is Markdown in `chapters-md/`; the master `.docx` is legacy
- Language: Bengali (বাংলা)

## Writing

- **Read `docs/style-guide.md` before writing or editing any chapter.** It defines the voice, terms and numerals.
- Revision work happens in `chapters-md/` (see `docs/revision-spec.md`).
- `tools/check.sh <file>` runs Vale (`styles/Bangla/`) + Hunspell bn_BD; a hook runs it after every edit to `chapters-md/`. Add accepted words to `tools/wordlist.txt`.
- Editor agents in `.claude/agents/`: `beta-reader`, `line-editor`, `fact-checker` (all report-only).
- Website: every push to `main` publishes `chapters-md/` to GitHub Pages via mdBook (`book.toml`, `chapters-md/SUMMARY.md`, `site/`, `.github/workflows/pages.yml`). When a chapter is revised, delete its `> **খসড়া:** …` note.
- Ebook: `tools/build-epub.sh` builds `book/how-ai-makes-decisions/how-ai-makes-decisions.epub` with pandoc (metadata, CSS, fonts, cover and the chapter-label filter live in `ebook/`); check it with `epubcheck`. CI builds it too and the title page links to it.
- Images: each one is a hand-drawn HTML/SVG page in `ebook/art/` sharing `art.css`; `tools/render-art.sh [name ...]` renders them with headless Chrome to `chapters-md/images/*.png` (and `cover` to `ebook/cover.jpg`). Every image in a chapter needs Bengali alt text.
- Sources: `chapters-md/13_সূত্র.md` (shown as "Reference") lists the source for every real claim, grouped by chapter. Add to it when a chapter gains a real fact.
- Setup on a new machine: `brew install vale hunspell pandoc epubcheck`; put `bn_BD.aff`/`bn_BD.dic` (GPL-2, from the "bn-BD spellchecker" Firefox add-on by Bangla Type Foundry) in `~/Library/Spelling/`.

## Skills

- `.agents/skills/doc-coauthoring/` — Structured workflow for co-authoring documentation (context gathering, refinement, reader testing)
- `.agents/skills/docx/` — Creating, reading, and editing `.docx` files (docx-js for creation, XML unpack/edit/repack for editing existing docs)
