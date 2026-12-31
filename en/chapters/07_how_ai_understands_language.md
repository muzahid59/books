Chapter 7

# How AI Understands Language

![A phone with a half-written message, “on my,” and three yellow suggestions above the keyboard: way, own, phone.](images/07-opener.png)

You said "you."

Happy birthday to *you*. Nobody had to give you a list to choose from. You've heard that song so many times that the last word arrived before you went looking for it. Try another one: "Twinkle, twinkle, little ___." Now one that's harder: "After dinner, I want to ___."

The first two have one answer. The third has hundreds, but not just any word will do. *Sleep* works. *Refrigerator* doesn't. You knew that right away, too, though nobody ever gave you a rule about it.

Sophia's phone plays this game all day. She's late for practice, and she types "on my." Three words appear above the keyboard: *way*, *own*, *phone*. She taps *way*, and three new ones appear.

It's such a small thing that she's stopped noticing it. But when ChatGPT writes you a whole page about the French Revolution, the job underneath is the same one: predict what comes next, add it, and go again.

## One piece at a time

How does the keyboard know that "way" often follows "on my"? It has learned from a lot of writing which words tend to follow which. For every word that could go in that spot, it works out a chance. (These numbers are made up.)

| Written so far | What might come next |
|---|---|
| on my | way (62%), own (9%), phone (4%), … |
| on my way | home (31%), to (24%), now (12%), … |
| on my way home | ? |

Data, pattern, prediction, just as in Chapter 1.

A chatbot does this too. It takes your question as the "written so far," predicts what could come next, picks something, and adds it. Then it looks at everything again, including the piece it just added, and picks the next one. That's why an answer often appears bit by bit, as if someone were typing. And it usually doesn't take the top choice every time. There's some luck in it: likelier words come up more often, but not always. So if you ask the same question twice, you can get two different answers.

And where does a chatbot learn what comes next? In Chapter 2, people had to label every photo. Here, nobody has to. Take any sentence ever written, cover the last word, and ask the machine to predict it. Then uncover the word. There's the right answer, for free. Every page on the internet is a stack of flash cards that somebody else already filled in.

That's how you can train something enormous. GPT-3, with the 175 billion parameters you counted in Chapter 5, practiced on hundreds of billions of these cards, made from web pages, books and English Wikipedia. A model this big that has learned to predict text is called a **large language model**, or **LLM**. ChatGPT, Gemini and Claude are all built on one.

## What number is "grandma"?

A network works only with numbers. So before it can do anything with a sentence, the words have to become numbers.

First, the text gets chopped into pieces called **tokens**. A token can be a whole word, part of a word, or just a comma. "Where is the nearest hospital?" makes six: *Where*, *is*, *the*, *nearest*, *hospital*, and the question mark. Each token has a number on a long master list, like a jersey number. The number says which token it is. It says nothing about what the word means.

So each token also gets a second thing: a list of numbers of its own. A pixel needed three, for red, green and blue. In GPT-3, every token gets 12,288. Nobody fills them in by hand. They start out random, and training adjusts them, just as it adjusts the network's weights. Nobody can say what most of them stand for. What matters is which lists end up close together.

What do they end up saying? Look at this blank:

*My ___ makes the best pancakes.*

"Grandma" fits. So does "nana," and so does "dad." But "grandmaster" doesn't, even though it's spelled almost the same as "grandma." Over billions of sentences, words that fit the same blanks get pushed toward similar numbers. "Grandma" and "nana" end up close together. "Grandmaster" ends up somewhere else, probably nearer to "chess."

You've seen this before. In Chapter 6, a phone turned Sophia's face into a list of numbers, and two looks at the same face gave lists that were close together. Here, words used in the same way get lists that are close together.

The last chapter ended with a question: how much red is there in "sorry"? None. But there are thousands of numbers in it, and they come from the words that usually appear around it.

## The same question, for more

Here's something you can check yourself, because OpenAI has a free tool online that shows how its models chop up text. I counted the same question in three languages, twice: once with the master list GPT-4 used in 2023, and once with the newer one that came with GPT-4o in 2024.

| The question | Tokens, 2023 | Tokens, 2024 |
|---|---|---|
| Where is the nearest hospital? | 6 | 6 |
| ¿Dónde está el hospital más cercano? (Spanish) | 11 | 8 |
| Nasaan ang pinakamalapit na ospital? (Tagalog) | 14 | 10 |

![The same question cut into tokens by the 2024 list. English, 6 pieces: Where, is, the, nearest, hospital, question mark. Tagalog, 10 pieces: most of the words are cut into two or three, and “ospital” is cut in two.](images/07-tokens.png)

Same question, five words in Tagalog and five in English. But English "hospital" is one piece, and Tagalog "ospital" gets broken in two. Why?

The master list is made by going through a huge pile of text and finding the runs of letters that turn up most often. Those earn a place of their own. Everything else has to be built out of smaller bits. (Spanish spells "hospital" the same way, so it paid elsewhere: in 2023, *Dónde* alone took three pieces. By 2024, it was one.)

OpenAI doesn't spell out what was in its pile, but Tagalog is rare on the web in general. In American homes, it's one of the three most spoken languages after English, along with Spanish and Chinese. In a giant public copy of the web that GPT-3 learned from, it's about 1 page in 7,500. The Navajo greeting *Yá'át'ééh* takes six tokens. "Hello" takes one.

More pieces means more work. Businesses that build on these models usually pay by the token, so the same service can cost more to run in one language than in another. It can be slower, too. In 2023, researchers at Oxford compared many languages and found that the same text could take up to 15 times as many tokens in one language as in another. They called that unfair, and they pointed out that the gap is there before the model has even started on an answer.

The newer list narrowed the gap for Spanish and Tagalog. It didn't close it. *Whose data?* is still the question to ask.

## Which word matters?

Back to filling in blanks. Try this one:

*The pizza box won't fit in the fridge because the box is too ___.*

Big. Now change one word:

*The pizza box won't fit in the fridge because the fridge is too ___.*

Small. In both sentences, the last two words before the blank are "is too." If you looked only at those, you'd have no idea. The answer depends on the word before those, and on "won't fit," all the way back near the start.

Older programs had trouble with this. The simplest looked back only a word or two. Others read from left to right and tried to carry everything along in memory, and by the end of a long sentence, the beginning had faded.

The way out was to let the model look back. Before predicting the next piece, it goes over all the pieces so far and works out how much each one matters right now. For that last blank, "fridge" and "fit" should count a lot, and "the" hardly at all. This is called **attention**. You can think of it as weights again, but with a difference. Jen's weights stayed the same for every movie. These are worked out fresh for every new sentence.

![The sentence “The pizza box won't fit in the fridge because the fridge is too,” followed by a blank. Lines run from the blank back to earlier words: thick ones to “fridge” and “fit,” thin ones to “the” and “because.”](images/07-attention.png)

In 2017, a team of researchers, most of them at Google, built a network around this idea and called it the **transformer**. Their paper had a title you don't forget: "Attention Is All You Need." Now you can read the name ChatGPT. G is for *generative*: it produces text. P is for *pre-trained*: it did a huge amount of reading before anyone gave it a job. And T is for *transformer*. Since 2023, Apple has used a transformer in the iPhone's keyboard, too. So when Sophia taps *way*, the T in ChatGPT is right there under her thumb.

How far back can a model look? That limit is called its **context window**, and it's measured in tokens. Everything in your chat has to fit inside: your questions, its answers, the essay you pasted in. GPT-3's window was 2,048 tokens, a few pages. Newer models can take in whole books.

But fitting in the window isn't the same as being noticed, so put what matters most first or last. In 2023, researchers gave several models a stack of documents, with the answer to a question hidden in one of them. The models usually did best when that document was near the beginning or the end of the stack, and worse when it was in the middle. Newer models have improved, but it's still a good habit. It works on people, too.

**Think about it**

*Finish this sentence: "After dinner, I want to ___." Now have someone you live with finish it, and then predict what your best friend would say. What did you use to make that prediction? And what would a machine need to have read to predict* your *answer?*

## From autocomplete to assistant

A machine that has only learned to continue text isn't a good assistant yet. Ask it "What's a good first job for a 16-year-old?" and it may answer with "What should I wear to the interview? How much will I get paid?" It isn't being rude. On the internet, a question is often followed by more questions.

So the makers of ChatGPT trained it in three stages, and you've met all three:

| Stage | What happens | Where you've seen it |
|---|---|---|
| 1. Pre-training | It reads a huge amount of text and learns to predict the next token | The keyboard game |
| 2. Fine-tuning | People write example conversations, playing both the user and the assistant, and it learns from those | Chapter 2: examples with answers |
| 3. Learning from ratings | It writes several answers, people rank them from best to worst, and it learns to write the kind that ranks high | Chapter 4: rewards |

The third stage is the one I promised you in Chapter 4. There's a problem hiding in it: training takes far more answers than people could ever read. So the people rank some of them, and a second model studies those rankings until it can predict which answer a person would like better. That model becomes the judge. The chatbot writes, the judge gives a score, and the score is the reward. The whole thing is called **reinforcement learning from human feedback**, or **RLHF**.

How much difference do those last two stages make? In 2022, before ChatGPT came out, OpenAI showed people answers from two models. One was GPT-3. The other was more than 100 times smaller, but it had been through stages two and three. People liked the small one's answers better.

And as always, the machine learned what it was rewarded for. When OpenAI launched ChatGPT, it admitted that the answers were often too wordy. One reason: the people doing the ranking had preferred longer answers, because they looked more complete. If you've ever filled the last half page of an essay with nothing, you know exactly what ChatGPT was doing.

## The movie that wasn't there

Friday, 7:35. Sophia has a plan. "Everybody stop scrolling," she says. "I asked ChatGPT." (This conversation is invented, like the Johnsons.)

She had typed: *We want a funny mystery, PG-13, under two hours, that nobody in my family has heard of.* And she got one: *The Considerate Thief of Loon Lake*, from 2009, 104 minutes. Somebody in a small lake town is stealing things and returning them a week later in better shape than before, and the sheriff can't decide whether it's a crime.

"I'd watch that," says Mike.

"I'd watch that *twice*," says Jen.

So they look for it. It isn't on the first streaming service, or the second, or the third. Mason finds a documentary about loons. Sophia searches the title online, then the title and the year. Nothing. She goes back and asks, "Is this a real movie?"

*Yes!* says the chatbot. *It's a hidden gem.*

It had certainly done what she asked. Nobody in the family had heard of it.

When a chatbot makes something up and states it as fact, it's called a **hallucination**. And it doesn't happen only on couches. In May 2025, the *Chicago Sun-Times* printed a list of 15 books to read that summer. The authors were real, and some were famous. Ten of the books weren't. One was a novel supposedly by Percival Everett, set in a "near-future American West where artificially induced rain has become a luxury commodity." It sounds great. He never wrote it. The list had come from an outside company that supplies pages to newspapers, and the freelance writer who put it together had used AI and hadn't checked. "Huge mistake on my part," he told NPR.

Two years earlier, it had happened in court. A man was suing an airline, saying a metal serving cart had hit his knee on a flight. His lawyers handed the judge a document full of earlier cases that supported him. The other side couldn't find most of them. The judge went looking and couldn't find several, either, because ChatGPT had invented them, quotes and all. At some point, one of the lawyers asked ChatGPT about an invented case by name: "Is Varghese a real case." It told him that its cases were real. The judge ordered the two lawyers and their firm to pay a $5,000 penalty.

## Why it sounds so sure

Why would a machine make up a movie?

Think about how that title got written: one piece at a time, each one likely after the ones before it. Mystery movies often have names like that. A movie comes with a year, so here's a year, and with a running time, so here's one under two hours. Every piece fits. At no point did it have to look anything up. It was doing the thing it's best at, which is predicting what such an answer *would sound like*. Ask for the capital of France, and what sounds right is right, because the internet says "Paris" again and again. Ask for a movie nobody has heard of, and there's almost nothing to go on, but the sentence comes out just as smooth.

There's a second reason, and it comes from school. On a multiple-choice test, a blank gets you zero, but a wild guess might get lucky. So you guess. In 2025, researchers at OpenAI and Georgia Tech argued that chatbots are in the same position: most of the tests used to compare them give points for right answers and nothing for "I don't know." A model that bluffs beats a model that's honest about what it doesn't know. Once again, you get what you reward.

Many chatbots can now search the web before they answer, and that helps. It doesn't fix everything. They can pick a bad page, or misread a good one, and they'll still sound sure.

So does it *understand* language? People who study this disagree, partly about what the word means. It has clearly learned a lot: which words belong together, what a question is asking, how a mystery goes. Remember Max, the family dog, though. He knows that the hiss of the school bus means Sophia is home, and he has no idea what a bus is. A pattern can take you a long way without telling you whether what you just said is true.

That tells you how to use one. It's good at jobs where you can judge the result yourself: untangling a clumsy paragraph, explaining an idea a third way, giving you 20 names for a band. When the answer is a fact you'd act on, such as a date, a dose, a law or a quote, check it somewhere else. And don't ask the chatbot whether it's sure. Sophia tried that. So did the lawyer.

**Try it**

*Pick something you know better than most people: your town, your team, your job, a game you've played for years. Ask a chatbot for a list of 10 facts or recommendations about it, then check every one. How many are right? Can you tell the wrong ones by how they sound?*

## In one line

A language model turns words into numbers, works out which earlier words matter, and predicts what comes next, so it's very good at sounding right, and it can't promise you that it is.

The Johnsons watched the loon documentary. It was pretty good.

So far, the mistakes in this chapter have cost a movie night, a newspaper's pride and $5,000. But machines that predict are doing more serious work now. On Monday, Jen goes in for her yearly mammogram, and there's a new box on the form: *AI-enhanced reading, $40. Yes or no?* She has a pen, a clipboard and about a minute. What would you want to know before you checked a box?
