# Adaptation spec: *How AI Makes Decisions* (US English edition)

This is the content plan for every chapter of the English edition. It's built from the research in `en/docs/research/`:

- `fact-sheet.md`: what's common in American life, with sources
- `ch00-02.md`, `ch03-05.md`, `ch06-08.md`, `ch09-11.md`: the candidates for each chapter, plus everything rejected

This spec records the **choices**. The research files hold the evidence and the alternatives. Each case cited here has its primary source in the research file for its chapter.

**Status:** drafted and published (31 Dec 2026). Chapter status is in the table at the end.

## Decisions already made

- **Topics** and their order are the same as bn. Everything else was rebuilt for an American reader.
- **Reader:** teens and curious adults. **Narrator:** a knowledgeable friend talking to "you".
- **Spelling:** US. **No mention** of Bangladesh or the Bengali edition.
- **Real and checkable:** every example is real and checkable, and invented people and numbers are labeled as invented. **No politics.** Each example has one home chapter.
- **Commonness test:** every scene must be shared by teens and adults, national, backed by a figure, non-religious, and durable (see the plan).
- **Running thread:** "What should we watch tonight?"
- **Cast:** one recurring invented family.

---

## Book-wide

### The family (all invented; names are placeholders for the author to change)

Names follow the fact sheet's §11: common names for each generation, chosen so that no name stands in for a background.

| Role | Placeholder | Age | What they carry |
|---|---|---|---|
| Teen | **Sophia** | 16, sophomore, learner's permit | Main point of view. Has an iPhone (87% of teens do), uses YouTube and ChatGPT for homework. |
| Younger brother | **Mason** | 12, 7th grade | The gamer (ch 4), prints Sophia's photo to fool her phone (ch 6), gets the red flag (ch 9), plays the free game and keeps score (ch 11). |
| Mom | **Jennifer (Jen)** | mid-40s, nurse | Credit card, fraud text (ch 3), mammogram and credit limit (ch 8), Facebook, picks movie night (ch 5). |
| Dad | **Mike** | mid-40s, retail store manager | Android phone (ch 6). Checks Maps every morning (ch 1). The car's driving data raises his insurance (ch 11). |
| Grandma | **Linda** | 70s | Gets a voice-clone scare (ch 6). Her speech gets misheard by the voice assistant (ch 9). Hosts Thanksgiving (ch 10). |
| Grandpa | **Bob** | 70s | A human rule system: "never take the highway after 4" (ch 1). |
| Aunt | **Michelle** | 50s | The confident relative at Thanksgiving: "AI will take every job" (ch 10). |
| Cousin | **Jess** | mid-20s, customer support | What AI help actually changed at work (ch 10). |
| Dog | **Max** | — | The intro's learner (ch 0), the "dog" search in the camera roll (ch 2), a cameo in ch 4. |

**Surname:** Johnson, the second most common US surname, which signals no particular background. The author can change it.

**Point of view.** The family carries the scenes, mostly told through Sophia. "You" is used for the reader's own reflection and in **Think about it**. That way a 45-year-old isn't asked to *be* a 16-year-old. The narrator stays outside the family, as a friend who tells their story.

### The running thread: "What should we watch tonight?"

**Why it works for both readers:**
- About 9 in 10 Americans have a paid streaming service at home (Deloitte 2025).
- US viewers spend about 12 minutes deciding what to watch, up from 10.5 in 2023 (Gracenote/Nielsen 2025).
- Netflix says recommendations influence about 80% of hours streamed (Gomez-Uribe & Hunt, *ACM TMIS* 2015).

Friday movie night at the Johnsons' comes back in most chapters as a short beat. In chapter 5 it's the main example.

| Ch | Thread beat |
|---|---|
| 00 | Closing tease: the home screen already "knows" the family. |
| 01 | Movie night as a decision: options, information, a choice. A rule ("PG-13 or under, ends by 10") vs learning. |
| 02 | Thumbs up / thumbs down = labels. |
| 03 | **Home:** the Netflix Prize. A core part of the winning blend (matrix factorization) learned hidden factors that no one named; some can be interpreted, some can't (Koren, Bell & Volinsky, *Computer* 2009). The paper's "serious vs escapist" axes are labeled hypothetical, so don't present them as found. Also: one evening of a little cousin's cartoons on the family profile = an anomaly. |
| 04 | Autoplay and watch time as the reward (YouTube 2012). |
| 05 | **Home:** Jen's "will we like it?" judgement, worked as a single node (see ch 5). |
| 06 | **Home:** Netflix personalizes the thumbnail art each person sees (Netflix TechBlog, "Artwork Personalization", Dec 2017). |
| 07 | Sophia asks a chatbot for a movie pick and gets a convincing film that doesn't exist (an illustrative invented exchange, labeled as such). |
| 08 | The feed stop: who ranks what you see. |
| 09 | Light touch: who decides what reaches the home screen. |
| 10 | — (optional) |
| 11 | **Home:** "anonymous" Netflix Prize ratings. Narayanan & Shmatikov (IEEE S&P 2008) showed that a few ratings with rough dates single out most records. In a proof of concept, they matched 2 of about 50 sampled IMDb users. Netflix cancelled the second contest in March 2010, after an FTC inquiry and a privacy lawsuit. |

The Netflix facts above are **new**. The research agents didn't check them, so they go through the fact-checker. Spread the streaming services around (Netflix, YouTube, others) so the book doesn't become one company's story.

### Home chapters for cases that more than one chapter wanted

| Case | Home | Others point back |
|---|---|---|
| Speech recognition gap (Koenecke 2020) | 09 | 02 can mention data gaps without it |
| Apple Card | 08 | 09 (explainability) |
| Amazon résumé tool | 08 | 09 |
| Thanksgiving | 10 | 01 gets one line about the busiest travel day |
| Super Bowl | 03 (Super Flush) | — |
| Wisconsin DEWS | 09 | — |
| Texas STAAR automated scoring | 00 | 02 may recall it |
| Deepfakes | 06 | 11 (voice clones, briefly) |
| AI-text detectors | 10 | — |
| Ofqual 2020 | dropped (one optional line in 09) | — |
| COPPA / Google Gemini | 11 | — |

---

## Chapters

Each chapter keeps the shape: cold open → example first, then the name → **Think about it** → **In one line** → hook into the next chapter.

### 00 Introduction (`00_introduction.md`)
- **Cold open:** every school day, Max is at the door before the school-bus brakes have finished hissing.
  - **Data:** hundreds of hisses followed by Sophia walking in.
  - **Pattern:** "hiss, then my person."
  - **Prediction:** running to the door.
  - **Two errors:** a delivery truck with the same hiss (false alarm), and the day a friend's mom drives her home (a case the data never showed him).
  - A pattern can work without any understanding. Don't claim dogs can tell time.
  - Commonness: 45.5% of households own a dog (AVMA 2024).
- **Flip side:**
  - *Upstart:* 91% of loans fully automated in 2025.
  - *Hidden Workers* (HBS/Accenture 2021): 88% of employers say qualified candidates get filtered out. Quote it exactly.
  - *Texas STAAR:* an engine scores written answers first. School districts (not families) filed re-score requests: 2,758 (2024) to 64,489 (2026); a district pays $50 per recheck that doesn't change the score (Texas Tribune, Oct 7 2026).
- **Then:** the no-math promise; invented people labeled as invented; real claims sourced; map of the book.
- **Close:** the Friday movie-night tease.

### 01 What is a decision? (`01_what_is_a_decision.md`)
- **Scene:** 7:41 a.m. Mike types the school into Google Maps: 19 minutes (yesterday 14).
  - The rule (distance ÷ speed limit) says 11 every time.
  - Grandpa Bob's rule ("never take the highway after 4") is right most days and confidently wrong on the day of a crash.
  - Commonness: 53% of students get to school by car; 70% of workers drive alone.
- **Rule that works:** the basic thermostat on the wall. 89% of homes have one (EIA RECS 2020), and 50.7M homes "set one temperature and leave it there."
- **Data / pattern / prediction:**
  - Phones as traffic sensors (Google 2009).
  - The 99-phones-in-a-wagon "traffic jam" (Weckert 2020) as the memorable proof.
  - Google: ETAs accurate for over 97% of trips (Google 2020).
- **Patterns change:**
  - Lockdown traffic fell up to 50%. Google made Maps trust the last 2–4 weeks of patterns most. Don't say "retrained"; that's The Register's word.
  - In March 2020, a metric Instacart used to judge its in-stock model fell from 93% to 61% (Fortune). Don't call it the main metric or "accuracy". Training on about the last 10 days of data brought it back to about 85%. **Cut from the ch 1 pilot** (beta readers: repeats the Maps pandemic point; too many numbers). Fortune doesn't mention flour, and credits 85% to several fixes, not the 10-day window alone.
- **History:** Turing 1950 → the 1956 Dartmouth workshop, whose 1955 proposal coined "artificial intelligence" → Deep Blue 1997 (search, not learning) → AlexNet 2012 → ChatGPT. US adults who have used ChatGPT: 18% → 23% → 34% → 44% (Pew; the 2026 question wording changed).
- **Umbrella:** AI ⊃ machine learning ⊃ deep learning.
- **"Whose data?":** your family's phones; chatbots trained mostly on the English-language internet.
- **Thread:** movie night as a decision.
- **Dropped:** Zillow (adult-only, optional as one paragraph); the food-delivery ETA.

### 02 Learning from examples (`02_learning_from_examples.md`)
- **Cold open:** "You've already trained an AI, for free." Google's reCAPTCHA page **used to** say that solving its puzzles helps "digitize text, annotate images, and build machine learning datasets" (quoted from 2014 to 2021). The live page no longer says it, so use the past tense and cite a dated archive snapshot.
- **Scene:** search "dog" in Sophia's camera roll. Max shows up, plus a fuzzy bath mat.
  - A labeled-photo table with hard cases.
  - An invented 1,000-photo train/test split.
- **MNIST:** handwritten digits from Census staff and high-school students. NIST trained on the staff's neat digits and tested on the students' messier ones. That made the test unfair, so LeCun's team mixed the two. One story covers labels, train/test and data gaps.
- **Overfitting:**
  - The friend who memorized the driver's-permit practice app word for word.
  - Zech 2018: a pneumonia model recognized the *hospital*, by a metal marker in the corner of the X-ray.
  - Husky vs wolf, told honestly: the researchers built the bad model on purpose.
- **Who labels:**
  - ImageNet: "almost 50,000 workers from 167 countries" labeled images (Fei-Fei Li, TED2015).
  - TIME 2023: Kenyan Sama workers labeled violent and abusive text for OpenAI's safety filter. **Pay cut from the draft** (author, Dec 2026): the section is about who labels, not wages. If the $1.32–2/hour figure comes back, add Sama's ($1.46–3.74 after tax) and OpenAI's responses with it.
  - iNaturalist volunteers.
- **Data gaps:**
  - Shankar 2017: about 45% of ImageNet's located images came from the US.
  - DeVries 2019: about 10% less accurate for low-income homes. Check the figure in the PDF.
  - Frame: "you're the majority of the data, which is why it works for you."
- **Thread:** thumbs up/down = labels.
- **Callout idea:** what labels would you need to teach a model to sort your camera roll?

### 03 Finding patterns on its own (`03_finding_patterns_on_its_own.md`)
- **Scene:** summer road trip to Grandma's. Jen's phone buzzes: "Did you attempt a $489.99 purchase in Phoenix?"
  - Her spending groups (groceries on Sundays, gas twice a week) were learned with no labels. Phoenix is an **anomaly**.
  - Sophia spots the text.
  - Commonness: 82% of adults have a credit card; 16% had card fraud last year.
- **False alarm:** the card is declined at a gas station three states away. 15% of cardholders had a false decline in the past year (Javelin 2015, survey from 2014, industry; flavor only).
- **Big false alarm:** the Super Flush. In the 15 minutes after the halftime show, NYC's water use spiked by the equivalent of 761,719 toilet flushes. The source is the NYC DEP's own post. Its hashtag names the performer, so cite it without quoting its text, and never name the performer in the book.
- **Coordinated fakes:**
  - US v. Michael Smith spread bot streams thin "to avoid anomalous streaming as to any single song." He pleaded guilty and was sentenced to 18 months in 2026. Can be told as a heist, from his side.
  - CopyCatch: Facebook's detector for bought likes. It hand-checked 22 of 22 clusters and all were fraud (5 from fake accounts, 17 from real accounts that had been compromised).
- **Correlation isn't cause:** Google Flu Trends was "part flu detector, part winter detector" (critics' phrase, Lazer et al. 2014, about the **first version only**; they mostly blame the 2011–2013 errors on changes to Google's search engine), which is why its builders had to filter out search terms like "high school basketball." Optional box: the beer-and-diapers myth.
- **Limit:** the model can say "unusual," but only Jen can say "that was me."
- **Thread (home):** the Netflix Prize's hidden taste dimensions.
- **Dropped:**
  - People You May Know (Facebook skews adult).
  - The cricket false alarm.
  - The Google 2012 "cat neuron" (a possible teaser in ch 5).

### 04 Learning by trial and error (`04_learning_by_trial_and_error.md`)
- **Scene:** Mason won't read the tutorial. He falls in the pit 200 times, then pulls off a trick the game never taught him. That gives the whole vocabulary: agent, environment, actions, reward. Keep the game generic and unnamed. Commonness: 85% of teens play games, and 60% of adults play weekly.
- **Spine:** OpenAI hide-and-seek (Baker et al. 2020): six rounds of strategy and counter-strategy, and box surfing.
- **Emergent strategy:** DQN dug a tunnel in Breakout (Mnih 2015).
- **Reward hacking:**
  - Opener: the Hanoi rat-tail bounty of 1902 (Vann 2003), not the unsourced cobra story.
  - CoastRunners: the boat looped a lagoon and scored 20% above humans (OpenAI 2016).
- **Designing a reward:** Gran Turismo Sophy (Sony AI, *Nature* 2022). Its penalties for unsporting play are what made it a clean racer.
- **Deployed RL:**
  - YouTube's 2012 switch from clicks to watch time (also the thread beat).
  - Facebook's send-or-drop push notifications (Gauci et al. 2018).
- **AlphaGo:** Move 37. Note that it first learned from human games. Kept short and placed before hide-and-seek (author, Dec 2026). The ChatGPT section refers back to it.
- **RLHF preview:** the April 2025 GPT-4o update. Several changes weakened its main reward, and a new thumbs-up/down signal "likely" amplified the flattery. Say the signal "helped tip" it, not that it caused it alone. OpenAI rolled the update back within days and called it "the wrong call."
- **Callout:** pick a score that matters at your school or job. What does it make people better at, and what do they stop caring about? This replaced the test-scores student, so it works for adults too (author, Dec 2026). Optionally one line on Wells Fargo 2016.
- **Dropped:**
  - YouTube REINFORCE (too much YouTube in one chapter).
  - Campbell 1976 on test scores. **Cut from the draft** (author, Dec 2026): beta readers put it first on their cut lists.
  - Max learning to sit (a possible one-line opener).

### 05 Neural networks (`05_neural_networks.md`)
- **Scene (thread home):** Friday night. Jen has a gift for picking movies the whole family likes. Her judgement becomes a single invented node with three inputs:
  - Is it a genre we like?
  - Is it under 2 hours?
  - Did people we trust rate it well?

  The lying clue is the **trailer looks amazing**: it gets a low weight, the way the shiny mango lied in bn.
- **Toy numbers:** inputs × weights + bias vs a threshold, set out in a table. Labeled as invented.
- **Backprop:**
  - After a flop movie night, Jen trusts the trailer less, adjusting each weight by its share of the blame.
  - For layers: a basketball coach replaying a missed free throw. Was it the knees, the elbow or the release?
- **Layers and "deep":** the same node idea, stacked.
- **History:**
  - The 1958 Perceptron hype. NYT: "walk, talk, see … be conscious." Attribute this to the Navy.
  - Backprop, 1986.
  - Neural networks reading bank checks from 1996. Say "a large share", or "by LeCun's own estimate, more than 1 in 10".
  - AlexNet on two gaming GPUs.
  - The 2024 Nobel Prize (Hopfield, Hinton).
- **Scale:** GPT-3 175B, Llama 3.1 405B. Counting one parameter per second would take about 5,500 and about 12,800 years. Compare with about 86B neurons in a brain and 100–400B stars in the Milky Way. Never quote a size for GPT-4.
- **Callout / try it:** Quick, Draw! (check it's still live).
- **Dropped:**
  - Watermelon: racist imagery risk.
  - Milk sniff test: kept as the fallback.

### 06 How AI sees (`06_how_ai_sees.md`)
- **Scene:** Mason prints Sophia's yearbook photo and holds it up to two phones. Her iPhone refuses; Mike's Android opens.
  - Pixels are numbers. A flat camera sees the same numbers either way.
  - CNN layers go from edges to parts to faces (Zeiler & Fergus).
  - Depth is the extra evidence. Apple: Face ID "always requires depth information."
  - Commonness: 87% of teens have an iPhone (Piper Sandler 2025). About 6 in 10 phones sold or in use in the US are iPhones (Counterpoint shipments, web traffic); there's no adult ownership survey.
- **Sources for 2D face unlock:**
  - Samsung's US support page (ANS10002519; the ANS00091485 link in the research file is dead): face recognition is "less secure than Pattern, PIN, Iris, or Fingerprint."
  - Which? (UK): 133 of 208 phones opened with a printed photo.
- **Seeing without learning:** MLB's 2026 strike zone, a written formula based on the batter's height (17 inches wide, 27–53.5% of height). Claim only that the strike *decision* is a written rule: whether the ball tracking uses learning is unknown. Kept short, and placed before the phone sections so the paper photo leads straight into deepfakes.
- **Deepfakes:**
  - The generator vs detector arms race (GANs, Goodfellow 2014).
  - Meta's Deepfake Detection Challenge (2020): the best public-leaderboard model scored 82.6%. On 10,000 new videos no one had seen, the eventual winner managed only 65.2%.
- **Scams:**
  - MrBeast's $2 iPhone ad (2023), for teens.
  - The Tom Hanks dental ad, for adults.
  - Arup: about $25M lost after a video call where everyone else was a deepfake. Don't call it "live": police believe it was pre-recorded, with no interaction (Hong Kong government reply LCQ9, June 26, 2024). Don't give the employee a gender.
  - Grandma Linda gets a voice-clone "family emergency" call (FTC alert, 2023). The FBI's advice is a family secret word (IC3 PSA, Dec 2024). The FTC's advice is to call back on a number you know.
- **Thread (home):** Netflix's personalized artwork, cut to one paragraph after the beta read. Checked against the 2017 and 2018 TechBlog posts.
- **Flat cameras:** some 2D phones resist photos (Which? on Pixel 8–10), so don't say a flat picture holds no clue that it's paper.
- **Points to:** medical imaging (ch 8) and face-recognition bias (ch 9).
- **Dropped:**
  - Self-checkout cameras (a possible aside).
  - Snapchat lenses (teen-skewed).
  - The Omnilert "Doritos" alert (police, race, pending lawsuit).

### 07 How AI understands language (`07_how_ai_understands_language.md`)
- **Cold open:** "Happy birthday to ___." Everyone is a next-word predictor.
- **Scene:** Sophia types "on my" and the keyboard offers "way". That grows into ChatGPT writing token by token. Apple says the iPhone keyboard has used a transformer since iOS 17, so it shares the "T" with GPT.
- **Tokens:** "Where is the nearest hospital?"
  - English 6 tokens, Spanish 8, Tagalog 10 (o200k); 6, 11 and 14 in the 2023 list (cl100k). Re-run with tiktoken when drafting (Dec 2026).
  - Tagalog is the 3rd most common non-English home language in the US, but only 0.0132% of Common Crawl (CC-MAIN-2026-51). Don't give Common Crawl's 44% English share: it reads as a contradiction of ch 1's 93% for GPT-3.
  - A Navajo greeting takes 6 tokens.
  - The newer tokenizer narrowed every gap.
  - Petrov 2023: up to 15× differences.
  - Both translations match published phrase guides. Native speakers still need to check them.
- **Attention:** fill-in-the-blank (Vaswani 2017).
- **Three training stages:** pretraining, fine-tuning, RLHF (this delivers on ch 4's promise). InstructGPT: 1.3B preferred over 175B.
- **Hallucination:**
  - The Chicago Sun-Times' 2025 summer reading list: 10 of the 15 weren't real books by the authors named (cite NPR or Snopes for the count).
  - Mata v. Avianca (2023): one $5,000 sanction, shared by the two lawyers and their firm. Don't say the lawyer asked ChatGPT about Varghese *before* filing: his accounts conflict (order, findings 45–47).
  - Thread: the movie that doesn't exist. Search any invented title first; the first draft's turned out to be a real e-book.
  - Why it bluffs: tests reward guessing over "I don't know" (Kalai et al. 2025).
- **Context window:** "Lost in the Middle" (2023).
- **Try it:** ask a chatbot for a list, then check each item.

### 08 AI in the real world (`08_ai_in_the_real_world.md`)
- **Scene:** one week of the Johnsons. Each stop is a real system:
  - **Jen's mammogram:** "AI-enhanced reading, $40" (RadNet). 36% opted in, and detection was 43% higher among them: 21% was credited to the AI, 22% to higher-risk women choosing it (RSNA press release, Dec 2024, abstract R5B-SPBR-4). RadNet's latest figure is "above 45%". Evidence: Sweden's MASAI trial (29% more cancers found, no rise in false positives) and the 2026 overdiagnosis caveat. Don't claim fewer cancers between screenings: the 12% drop in the 2026 results wasn't statistically significant.
  - **Sophia's dental X-ray:** an FDA-cleared cavity detector (Pearl K210365). Adoption figures are unverified, so don't claim it's common. Its clearance says second reader, only after the dentist's own read. **Added in the draft:** a study with a fake AI shows why (Dratsch et al., *Radiology* 2023: 27 radiologists; the most experienced fell from 82% to 46% when the suggestion was wrong, beginners from 80% to 20%). It didn't compare the two orders, so don't say it did.
  - **Sophia's first job application:** McDonald's "Olivia" chatbot (McHire, used by "over 90% of franchises"). The 123456-password breach becomes a "where did your data go?" aside. The 64 million is the researchers' count, and the personality test isn't used at every restaurant. Workday bought Olivia's maker, Paradox, in Oct 2025.
  - **Jen's credit limit:** Apple Card 2019 and the NYDFS 2021 report. No unlawful discrimination, but "a perceived lack of transparency." US law makes lenders give reasons for a denial, but usually not for a smaller amount that the customer accepts (Reg B, 12 CFR 1002.2(c)). A partly granted limit *increase* is a gray area, so keep "probably".
  - **Groceries:** Instacart price tests. 74% of items had more than one price (193 submissions analyzed), and the largest gap was 23% for the same item; Instacart ended the tests in Dec 2025. Volunteers took screenshots, in five separate store tests. Uber surge is one line. Wendy's 2024 backlash was left out.
  - **Feeds:** Facebook weighted emoji reactions 5×, later cut, with "angry" at 0 (Jen). YouTube recommendations (Sophia): about 70% of watch time, per YouTube's product chief in Jan 2018. No newer official figure exists, so date it.
- **Hiring home:** Amazon's résumé model. Mobley v. Workday in one sentence: "alleged", "pending". Recheck its status before printing (hearing set for March 9, 2027). The 1.1 billion rejected applications in Workday's filing were **cut from the draft**: the figure counts every rejection, including those made by people. iTutorGroup as the contrast: a hard-coded rule, not learning.
- **Framing fact:** the FDA lists over 1,700 such devices (Dec 2026) and says the list isn't complete. **Author decision:** under a 2026 executive order the FDA renamed it the "Super Intelligence-Enabled Medical Devices" list. Name it neutrally ("the FDA's public list of AI medical devices") and cite the current URL.
- **Close:** a "who decided, and did they know?" table (draft in `ch06-08.md`).

### 09 Bias, fairness, and who decides (`09_bias_and_fairness.md`)
- **Opener (optional):** the voice assistant mishearing someone. Koenecke 2020: five companies averaged 35% word errors for Black speakers vs 19% for White speakers. The study measured **race**, not age, so don't attach the numbers to Grandma Linda. Give them as the study's finding, not as a family member's experience.
- **Running case:** Mason, doing fine with B's, gets flagged **red** by his school's dropout early-warning list. His school's system is generic: such systems are common, and his school's is invented.
  - The real numbers come from Wisconsin's DEWS (The Markup 2023; Perdomo et al., FAccT 2025). 74% of the students it predicted wouldn't graduate on time did graduate. The source doesn't tie the 74% to the "red" label, so say "warnings", not "red dots".
  - The false-alarm rate was 42 points higher for Black students than White students, per the state's own analysis. The Markup defines that rate differently from the 13% and 43% in the two-school table, so don't say they measure the same thing.
  - No reliably detectable effect on graduation.
  - **Ending beat:** Wisconsin paused DEWS and pulled it from school dashboards in October 2023 (DPI notice). That's a real answer to "who decides".
  - 52% of US high schools had an early-warning system (2014–15; open the Dept. of Education brief itself).
  - Report the numbers without arguing a cause.
- **Impossibility result:** an invented two-school table (`ch09-11.md`) where "red" is equally trustworthy in both schools but the false-alarm rates are 13% vs 43% (Kleinberg et al. 2016; Chouldechova 2016, cited for the math only). Show what breaks when you even them out: either "red" stops meaning the same thing, or Cedar's misses jump to 24 of 30.
- **Bias through the target:** Obermeyer 2019. The algorithm predicted cost, not illness; predicting health as well as cost cut the bias 84% in a test. Don't say it was rolled out.
- **Faces:**
  - Gender Shades: 0.8% vs 34.7% error.
  - The follow-up (Raji & Buolamwini 2019): within 7 months, the named companies' error on darker-skinned women fell by 17.7–30.4 percentage points (units confirmed in the PDF). Don't say nobody had tested the unnamed companies: the ACLU had tested Amazon's in July 2018. Amazon and Kairos, not named, stayed at 31.4% and 22.5%. *Audits work.*
  - NIST 2019: differences of 10× to 100× across groups. **Left out of the draft.**
- **Language:** GPT-4's MMLU scores. Spanish barely drops (84.0 vs 85.5); languages with less text drop a lot. **Left out of the draft:** ch 7 covers the language gap.
- **Black box:**
  - Caruana's asthma model: accurate, so undeployable.
  - The US credit denial letter. Reg B (12 CFR 1002.9) requires a lender either to give specific reasons or to tell you that you can ask for them, and then give them.
  - Apple Card points back to ch 8.
- **Who decides / who checks:** NYC Local Law 144 bias audits, with weak enforcement: across the same 32 companies, the city found 1 problem and state auditors at least 17 possible ones (report 2024-N-6, Dec 2025). The EU AI Act's rules for high-risk systems in education, hiring and credit apply from Dec 2, 2027 (Regulation (EU) 2026/1744). **EU cut from the draft** after the beta read.
- **No-politics verdicts:**
  - COMPAS (courtroom risk scores): skip it.
  - The Detroit wrongful arrest: optional, one paragraph, told as a technology error, citing the settlement. **Left out of the draft.**
  - Workday: one sentence or none.

### 10 The future and you (`10_the_future_and_you.md`)
- **Scene:** Thanksgiving at Grandma Linda's. Aunt Michelle announces, "AI's going to take every job" and tells Sophia not to bother with college. Sophia tests the claim with three questions (what exactly is the claim, what's the evidence, who was measured). Commonness: 86% planned to celebrate (YouGov 2025).
- **Cast facts set here (invented):** Sophia got the McDonald's job. Jess is Michelle's daughter, 25, and answers chats for a luggage company; nine started with her, and this year two were hired (she doesn't know if AI is why). Linda was a bank teller in 1978. Mike's chatbot-made holiday schedule gives shifts to Dana, who quit.
- **Evidence:**
  - Brynjolfsson et al., *QJE* 2025: +15% on average, about +30% for newer agents. 5,172 agents, of whom only 1,636 got the AI, so don't say they all did.
  - BCG jagged frontier (*Organization Science* 2026): 12.2% more tasks, 25.1% faster, 29.9–33.9% higher scores. The harder brand problem went to a **separate** half of the 758: 84.5% right without AI, 70.6% with it, 60% with AI plus a short lesson. AI answers were rated more convincing than non-AI ones among wrong answers too.
  - Stanford "Canaries" (Aug 2026): 22–25-year-olds in the most AI-exposed jobs are 19% below where they'd be had those jobs kept pace. It comes from less hiring, not more firing; it isn't a causal claim; it's smaller in national surveys and shrinks with an education control.
  - Yale Budget Lab: "has not experienced a discernible disruption" is the Oct 2025 report. The Dec 1, 2026 update says "no connection to changes in employment or unemployment".
  - BLS: customer service reps projected −5% for 2025–35 (replaces the −5.0% by 2033 figure).
  - Autor (*QJE* 2024): the majority of 2018 *workers* were in job specialties added since 1940 (an estimate).
  - ATMs (Bessen 2015): 20 tellers per average urban branch in 1988, 13 in 2004; more branches, so teller jobs didn't fall. The later decline: 600,500 in 2008 (BLS, *Monthly Labor Review*, Nov 2009, which projected 638,000 by 2018) to 339,200 in 2025 (BLS Occupational Outlook Handbook). BLS cites branch closures and online banking, among other causes, so don't blame phones alone.
  - College: BLS Table 5.1, 2025, full-time workers 25 and over: $1,578 a week with a bachelor's, $966 with a high school diploma.
- **Experts and the wording:** Grace et al. (JAIR 2025, 2,778 researchers) gave a 50% chance that machines can do every *task* by 2047, but every *occupation* only by 2116. Two different groups answered. Hinton vs LeCun and the term AGI were **cut from the draft** after the beta read.
- **Detectors:**
  - OpenAI's withdrawn classifier caught 26% and falsely flagged 9%.
  - Liang 2023: 61% of non-native essays flagged.
  - Vanderbilt: a 1% false-positive rate would have meant about 750 papers wrongly flagged. Turnitin's 1% counts papers, not sentences.
- **Seven questions:** the three from dinner, plus four more in a short list (who gains, compared with what, who pays, has it been predicted before).
- **What to learn next,** for teens and adults, including a direct answer on college.
- **Try it:** three small tasks with a chatbot, checked: your own jagged frontier. The "one with AI, one without" comparison was dropped for this.
- **Hook** into privacy: Jen's weather app knows she's at Linda's.

### 11 Data privacy (`11_data_privacy.md`)
- **Cold open:** a dot on a map with no name. The reader works out that it's Jen, then meets the real version: the NYT 2018 location story. Leave the teacher's name out. The reprint says she let the paper review her data, not that she agreed to be named.
- **Scene:** Mason's game, the Friday after Thanksgiving. Every time a company learns something about a Johnson, it's a point on the fridge (9, then 41, then 58). Each stop has a real US case:
  - **Weather app, "always":** the NYT app tests (20 apps, 17 sent exact locations, one reached 40 companies), and Mobilewalla, which the FTC said kept ad-auction data even when it lost (500M+ IDs, from auctions *and* other sources). X-Mode and Gravy were left out.
  - **Mike's car:** an insurance report full of Sophia's hard braking. GM/OnStar (FTC order, final Jan 2026): GM neither admitted nor denied it, and stopped selling in March 2024, so never name Mike's car. The consent rule has exceptions. The NYT driver called *himself* careful.
  - **Mason's free game:** he picks 1987 as his birth year. A general-audience game may rely on that; one made for children may not.
  - **Google Gemini (FTC, Dec 16, 2026):** on by default for under-13s, $1 billion, the largest COPPA amount. **Replaced Epic/Fortnite** (no longer the biggest, and not about AI). It's a proposed order. **Before printing, check that the judge approved it** and open Google's full statement: its response is known only from summaries of Reuters.
  - **10:30 p.m., Sophia's chatbot confession:** never say what she typed. The 2025 ChatGPT shared-links incident. Meta AI's public feed was **cut from the draft**. Don't say a shared link survives deleting the chat, as the research file does: OpenAI's help page says otherwise.
  - **Linda's DNA kit:** 23andMe (bankruptcy March 2025, $305M, about 1.9 million deleted accounts). Its privacy statement had allowed a sale since 2007 (court opinion, p. 4).
  - The card tap and YouTube stops were **cut** to keep the day from becoming a list.
- **Thread (home):** the Netflix Prize re-identification. The 99% result (8 movies, 2 wrong, dates within 14 days) assumes you know her *ratings* too, so say "what she thought of them". Cite the IEEE version. The two-movie figure (68%) was cut.
- **Consent:**
  - Pew 2023: 56% always, almost always or often click "agree" without reading.
  - NameDrop: 98% missed the first-born-child clause.
- **Laws:**
  - No comprehensive federal privacy law.
  - More than 20 states have passed one (23, or 24 with Florida); 19 or 20 are in effect. Recount before printing.
  - California's DROP: residents only, 600+ brokers, with exemptions, so say "most of what they've collected".
  - COPPA stops at 13. COPPA 2.0 and the KIDS Act each passed one chamber and hadn't become law in Dec 2026. Unfinished bills die in January 2027, so check before printing.
  - GDPR for comparison, in one sentence.
- **Settings:** iPhone location and Precise Location; Tracking (it can't be turned on for under-18s); Android advertising ID; ChatGPT data controls; free copies of insurance reports.
- **One test to remember:** "Does it need this to do what I came for?"
- **Close (whole book):** Mason asks whether Max counts. Back to the hiss at the door from the Introduction.

### 12 Glossary / 13 References
- **Glossary:** written from the final chapters, in English alphabetical order, each entry pointing to its chapter.
- **References:** rebuilt from the en fact-checks. Kept bn cases reuse their entries from `bn/chapters/13_সূত্র.md`.

---

## Author decisions (Dec 2026)

1. **Names:** keep the Johnsons as listed.
2. **Point of view:** the family is told in third person; "you" is for the reader's own reflection and **Think about it**.
3. **Ch 9's flagged student:** Mason, now (12, 7th grade).
4. **Sourcing:**
   - Call the FDA list "the FDA's public list of AI medical devices" and cite the current URL.
   - Cite the NYC DEP Super Flush post for its number only. Don't quote it and don't name the performer.

5. **Art (26 Dec 2026):** an independent set for this edition. Max is the through-line, yellow means "the prediction", and no faces are drawn except Sophia's, in Max's thought in the Introduction. See **Art** in the style guide.

## Status

| Ch | Spec | Fact-check | Draft | Reviewed | Approved |
|---|---|---|---|---|---|
| 00–11 | approved | done (spec level, Dec 2026) | 00–13 drafted | 00–11: beta, line edit and fact-check done (Dec 2026); 12: checked against the chapters; 13: checked against the chapters and sources, about 30 of them by search only because the sites block automated access (31 Dec 2026) | 00–03 (31 Dec 2026) |
