# Style guide: How AI Makes Decisions (US English edition)

Read this before writing or editing any chapter. The content plan (scenes, cast, cases) is in `en/docs/adaptation-spec.md`.

**Tuning fork:** the opening of `en/chapters/00_introduction.md`, once the author approves it.

## Voice

- **Who's talking:** a knowledgeable friend. Excited, a bit funny, honest about failures. Never a lecturer, never a salesperson for AI or against it.
- **Reader:** an American 16-year-old and a curious 45-year-old reading the same page. Neither is technical. Both have a phone.
- **The family:** the Johnsons carry the scenes, told in third person. "You" is for the reader's own life: reflections, questions, **Think about it**. Never make an adult reader pretend to be 16.
- **Show, don't label:** the bus brakes, the Maps ETA, the gas-station card decline. Not "consumers" or "users" or "society".
- Rights are stated as plain fact, not as a sermon.

## Sentences

- Plain American English that also reads easily for someone whose first language isn't English. That means no slang that will date, and no idioms that only make sense to Americans when a plain phrase works.
- Mix short and long. After a long explanation, land a short sentence.
- Use verbs, not noun chains: "the model learns", not "learning is performed by the model".
- Avoid: "utilize", "in order to", "it is worth noting", "delve", "leverage", "in today's world", "the reader", "dear reader". And avoid stacked hedges.
- Don't repeat the same word within a sentence.

## Terms

- Name a thing after the reader has seen it work: example first, then the term in **bold**.
- After the first use, keep one word per idea: **pattern** (not "trend" or "signal"), **prediction** (not "forecast" or "guess", except in a character's speech), **data**, **learning**.
- "AI" without periods. "Machine learning" in lowercase. Product names as the company writes them: ChatGPT, YouTube, iPhone.

## Numbers and punctuation

- Numerals for 10 and above and for all measurements, money and percentages: "Chapter 3", "45.5%", "$40", "19 minutes". Write out one to nine in running speech ("three steps").
- Use %, not "percent". Use "percentage points" for differences between percentages. "x times" for multiples ("five times"; write "5×" only in tables).
- US units: miles, °F, pounds.
- Em dash with no spaces: "a pattern—and a guess". Use dashes sparingly.
- Double quotes for speech and quoted words; single quotes only inside double.
- Chapter references use the book's numbering: "Chapter 5". The file numbers match.

## Real and invented

- Every real example must be checkable, with its source in `13_references.md`.
- Invented people (the Johnsons) and toy numbers are labeled as invented in the text, briefly and once per chapter where needed.
- Report findings at the strength the source states them. "Alleged" and "pending" mean what they say.
- No politics: no partisan figures, elections, policing debates, or culture-war framings. Give race and gender numbers when a study measured them, without arguing a cause the study didn't establish.
- Each example has **one home chapter** (see the spec). Elsewhere, point back to it.
- The running thread is **"What should we watch tonight?"** Keep it to a short beat except in its home chapters (3, 5, 6, 11).

## Chapter shape

1. **Cold open:** a scene or a puzzle in the first paragraph.
2. **Concept:** taught through the example first, then the name.
3. **At least one Think about it callout:** `**Think about it**` on its own line, then `*an italic question*`.
4. **Close:** `## In one line`, a one-sentence takeaway, then a hook into the next chapter.

## File conventions

- The first line of each chapter file is `Chapter N` (not in the introduction, glossary or references). Then `# Title`, then the opener image.
- Every image needs English alt text.
- `[Insert diagram: description]` is a placeholder until the art exists.

## Art

- **Max carries the book.** He's on the cover, on the first page, and on the last one, where the street is empty.
- **Yellow means "the prediction"** and nothing else: the bus Max expects, his thought of Sophia, "19 min", the keyboard's three words, the dot in Phoenix. The one exception is Chapter 9's class list, where the text itself names green, yellow and red dots.
- **No faces.** Show the object the decision appears on: a text, a form, a list, a map. The Johnsons aren't given a particular background, and drawing them would do that. The one person drawn is Sophia, in Max's thought in the Introduction: a simple smile, and her skin is the bubble's yellow, so she isn't given a background either.
- **No invented facts.** Numbers in an image must match the chapter. If the text gives two prices, draw two phones. Label made-up numbers as made up when the text around the image doesn't.
- Text in diagrams is about 34px or larger on the 1600px canvas, so it can still be read on a phone.

## Checks

`tools/check.sh en/chapters/<file>` runs Vale (built-in US spelling plus the rules in `styles/English/`). It runs automatically after every edit to `en/chapters/`. Add accepted words, such as names and product terms, to `styles/config/vocabularies/Book/accept.txt`.
