Chapter 9

# Bias, Fairness, and Who Decides

![A class list for Grade 7 on a computer screen. Every name has a colored dot next to it. Most are green and three are yellow. The one next to Mason is red.](images/09-opener.png)

"Do you know why I asked you to come in?" says Ms. Carter.

Mason thinks about it. "Is it the vending machine?"

"No," says the counselor. "What about the vending machine?"

"Nothing."

She turns her screen a little so he can see. It's a list of every seventh grader in the school, with a dot next to each name. Most are green. Some are yellow. His is red.

"It's a system that helps us notice students who might need support," she says. "Red means it thinks you might not finish high school on time."

Mason is 12. He gets B's. He hasn't started high school, so he's impressed to be failing at it already.

"Why?" he asks.

Ms. Carter looks at the screen, and then at him. "It doesn't say."

## Students like you

Mason, Ms. Carter and their school's list are invented. Lists like it aren't. By 2015, about half of the public high schools in the United States said they had some kind of early-warning system for students who might not graduate. Some are simple checklists. Others learn from data, and one of those has been studied closely. It was in Wisconsin.

Starting with a trial in 2012, the state scored its sixth to ninth graders twice a year, from 0 to 100, and gave each one a color: green, yellow or red. Schools that wanted to could look up their students. The score came from the usual three steps. The data was years of records about earlier students: attendance, test scores, suspensions, how often they'd changed schools, and also things like race and whether they got free or reduced-price lunch. The pattern was which of those students had graduated on time. The prediction was about you.

Look at what that means. A score of 90 didn't say that *you* had a 90% chance because of something you'd done. It said that, in the past, 90% of students *like you* had graduated on time. The machine had never met you. It had met people who looked like you on paper.

So how good was it? The state tested it in 2021. When the system said a student would graduate on time, it was right 97% of the time. When it said a student wouldn't, 74% of them graduated on time anyway. Three out of four of those warnings were wrong.

That sounds terrible, but it was partly on purpose. Think of a smoke alarm. You could build one that never goes off when you burn the toast, but it might also sleep through a small fire. Most of us would rather put up with the toast. The people who built Wisconsin's system made the same kind of choice, and one of them wrote it down: they were willing to accept about 25 extra false alarms to catch one more student who really wouldn't graduate. (That was the most they'd put up with. Overall, it came out at about three wrong warnings for every right one.)

Maybe that's a good trade. If a red dot brings you a tutor, a false alarm costs you nothing but some free help. But a dot can also change how a teacher sees you before you've said a word. A smoke alarm doesn't make people look at the toast differently.

And the false alarms weren't spread evenly. According to the state's own analysis, the false-alarm rate was 42 percentage points higher for Black students than for White students, and 18 points higher for Hispanic students. (The slides didn't give the rates themselves, only the gaps.) One slide asked whether the system was fair. The notes under it ended with "no."

We know this because reporters at a news site called The Markup asked for the records and published what they found in 2023. By then the analysis was almost two years old, and the state hadn't told the schools. Students the reporters talked to were surprised that the system existed at all.

## Where bias comes from

When a system's mistakes keep landing on the same people, that's called **bias**. (It isn't the bias from Chapter 5, the number that sets how picky a node is. The two only share a name.)

It's easy to imagine a villain here, somebody typing in an unfair rule. That can happen. But a system can end up unfair when nobody involved wants it to, and there are three common ways in.

**The past.** You saw this one in Chapter 8. Amazon's tool learned from 10 years of résumés, most of them from men, and it learned to prefer men. If the past was unequal, a machine that copies its patterns will hand you the same thing again and call it a prediction. You might think the fix is to hide things like race from the machine, which Wisconsin didn't do. Hold on to that thought for a minute.

**Who's missing.** Grandma Linda is making rolls. "Set a timer for 12 minutes," she tells the speaker on the counter.

*Okay,* it says. *Playing "Twelve Minutes."*

She tries again, slower and louder, the way everyone does.

It's funny once. It's less funny if it happens to you all the time, and for some people it does. In 2020, researchers at Stanford and Georgetown tested speech recognition from Amazon, Apple, Google, IBM and Microsoft on recorded interviews. For White speakers, the systems got about 19 words wrong out of every 100. For Black speakers, it was 35. The gap was still there when people said exactly the same phrases, so it wasn't about word choice. It was about how the words sounded. The researchers suspected that the systems hadn't heard enough Black speakers in training.

Faces had the same problem. In 2018, two researchers, Joy Buolamwini and Timnit Gebru, tested software from three companies that looked at a photo and said whether the person was a man or a woman. For lighter-skinned men, it was wrong less than 1% of the time. For darker-skinned women, one company's software was wrong 34.7% of the time.

How could a company not notice? The companies hadn't said how they'd tested. But the researchers also looked at two well-known collections of face photos, and in both, fewer than 1 in 10 of the people were darker-skinned women. If your test has very few darker-skinned women in it, your software can fail on them again and again and still get an excellent grade.

**The wrong question.** This one is the hardest to see. Hospitals use software to find the patients who need extra care, such as a nurse who calls to check on them. In 2019, researchers looked closely at one widely used program and found something odd. When a Black patient and a White patient had the same risk score, the Black patient was, on average, a lot sicker.

The program had never been told anyone's race. So much for hiding it. Where was the gap coming from? It turned out that it wasn't predicting who would get *sick*. It was predicting who would *cost a lot*. That sounds like nearly the same thing, and cost is easy to look up. But less money was being spent on Black patients who were just as ill, partly because it was harder for them to get care. So their care looked cheap, and the program read cheap as healthy.

Its predictions of cost were accurate. It gave a good answer to the wrong question. The good news is that you can change the question. In a test the researchers ran with the company, predicting health as well as cost shrank the gap by 84%.

## Fair to whom?

So let's fix Mason's list. We'll make it fair.

Here's the trouble. Fair *how*? Try it with two schools, Maple and Cedar, with 100 students each. (The schools and the numbers are made up.) At Maple, 10 students won't graduate on time. At Cedar, life is harder, and 30 won't. Nobody knows yet which ones. One system gives out red dots at both.

| | Maple | Cedar |
|---|---|---|
| Won't graduate on time | 10 | 30 |
| Will graduate on time | 90 | 70 |
| Got a red dot | 20 | 50 |
| Red dot was right | 8 | 20 |
| Red dot was wrong | 12 | 30 |

Is this system fair? Ask Ms. Carter, who has to decide what a red dot means. At Maple, 8 of the 20 red dots are right. That's 40%. At Cedar, it's 20 out of 50, and that's 40% too. A red dot means the same thing wherever you go. She'd say it's fair.

Now ask a student who's going to graduate. At Maple, there are 90 of them, and 12 got a red dot anyway: 13%. At Cedar, there are 70, and 30 got one: 43%. If you're doing fine, you're three times as likely to be wrongly marked, just because of the school you go to. That student would say it isn't fair at all.

They're both right. They did the math correctly, on the same table.

![Two groups of 100 dots, Maple and Cedar, with a red ring around every student who got a red dot. At Maple, 8 of 20 red dots are right, which is 40%, and 12 of the 90 students who will graduate are wrongly flagged, which is 13%. At Cedar, 20 of 50 are right, also 40%, but 30 of 70 are wrongly flagged, which is 43%.](images/09-fairness.png)

Can we give both of them what they want? Let's bring Cedar's wrong dots down to 13%, as at Maple. That means only 9 of the 70 Cedar students who'll graduate get a wrong dot, down from 30. There are two ways to get there.

- **Remove 21 of the wrong dots and keep all the right ones.** Lovely, but which ones are wrong? Nobody knows yet. That's why there's a system. And suppose you did find a way to be that much better at Cedar. Now 20 of its 29 dots are right, which is 69%. At Maple, it's still 40%. The same red dot is a serious warning at one school and less than a coin flip at the other, and Ms. Carter can't trust the color anymore.
- **Hand out fewer dots.** To keep red at 40%, Cedar gets only 15: 6 right and 9 wrong. Now both numbers match. But 30 students at Cedar needed help, and we've just missed 24 of them. At Maple, we missed 2 out of 10.

Push down on one spot, and something pops up somewhere else. In 2016, researchers proved that this isn't bad luck with our numbers. If two groups start out different, and the predictions aren't perfect, no system can be fair in all of these ways at once. A better computer won't get you out of it. This is arithmetic.

So somebody has to pick. Which matters more: that a red dot means the same thing everywhere, that students who are doing fine get left alone, or that nobody who needs help is missed? A computer can tell you what each choice costs. It can't tell you which cost is worth paying. That depends on what people care about, and no table will settle it.

**Think about it**

*You run a school. You can afford tutors for 30 students, and the system has given you 50 red dots. Would you rather help some students who didn't need it, or miss some who did? Now imagine you're the parent of one of those students. Does your answer change?*

## "It doesn't say"

Back to the question Mason asked first. Why?

Ms. Carter wasn't hiding anything. In Wisconsin, too, school leaders told reporters they'd had little or no explanation of how the scores were worked out. And with some systems, nobody could explain it even if they wanted to. In Chapter 5, you saw why: in a big neural network, the reasons are spread over millions or billions of numbers. Data goes in, an answer comes out, and nobody can tell you what the steps in between mean. That's called a **black box**.

Does that matter, if the answers are good? In the 1990s, a group of researchers wanted to help doctors decide which pneumonia patients had to stay in the hospital and which could safely go home. They trained several kinds of models on past patients. The most accurate was a neural network. Another was simpler and less accurate, but it wrote out its rules so that anyone could read them. One of them said this: if a patient has asthma, the risk of dying from pneumonia is *lower*.

Any doctor could tell you that's backward. Asthma makes pneumonia more dangerous. But the pattern in the data was real. When patients with asthma came in with pneumonia, they usually went straight to intensive care, and that care was so good that fewer of them died. The model saw that they did well. It didn't know why. If you'd used it to decide who goes home, it might have sent home the very people who needed the most help.

The neural network had learned from the same patients, so it had almost certainly picked up the same idea. The researchers could have fixed that mistake, because now they knew about it. What worried them were the ones they *didn't* know about, the ones a black box would never show them. So they passed over the most accurate model and used one they could read.

"Why?" is how you find the mistakes. It's also how you argue back. In one place, American law already gives you a right to that "why." You met it in Chapter 8: if a lender turns you down, it has to give you the specific reasons, or tell you that you can ask for them. The rule even says that "your score was too low" isn't good enough. Nothing like that came with Mason's red dot.

## Somebody has to look

When a machine gets it wrong, whose fault is it?

"The algorithm did it" is a tempting answer, because an algorithm can't get in trouble. But go back through this chapter and count the people. Someone decided to predict cost and not sickness. Someone decided that 25 false alarms were worth it. Someone decided whose faces to test on. Someone knew about the 42 points and didn't pass it on. The machine didn't make any of those choices.

But what people chose, people can change, and it helps when somebody from outside checks. Remember the software that failed on darker-skinned women? The researchers published their results with the three companies' names on them. Within seven months of getting the results, all three had put out new versions, and the one that had been wrong 34.7% of the time was down to about 17%. Then Buolamwini and another researcher, Deborah Raji, tested two more companies. One was still wrong 31% of the time. Neither had been named in the first study.

Checking has to be real, though. Since 2023, New York City has had a rule for employers that use certain automated hiring tools: have them tested for bias every year, and publish the results. The city looked at 32 companies and spotted one problem. State auditors went over the same 32 and, in a 2025 report, listed at least 17 possible ones. A rule helps only if somebody makes sure it's followed.

And Wisconsin? In October 2023, about six months after the story came out, the state took the scores off its schools' screens and said it was deciding what to do with the system. By then, researchers had looked at almost 10 years of its data, and they'd found two things worth remembering.

The first is that, after all those years, they couldn't say for sure that a red label had helped anyone graduate. It may have helped a little. It may not have helped at all. And helping was what the labels were for.

The second is stranger. They tried predicting with only facts about the *school* and the area around it, and nothing about the individual student: not one grade, not one absence. It worked almost as well. So maybe this machine had the wrong question, too. It kept asking, "Which students are in trouble?" The data was saying, "Which schools need help?"

Two of the students who had talked to the reporters later wrote about it themselves. Both were seniors taking AP classes. "We are living the true life," one of them said, "and not a 'predicted' life."

## Three questions for Ms. Carter

When Mason gets home, he announces that he's a dropout. Jen puts down her keys.

She calls the school the next morning, and she has her three questions from last week ready. Did a person or a machine decide this? What did it look at? And who can I ask if it's wrong?

A machine, says Ms. Carter. She's done some asking of her own since yesterday. It looks at test scores, at how students from the same school did in earlier years, and at absences. Mason missed 14 days last winter.

"He had the flu," says Jen. "And then he broke his wrist."

There's a pause, and the sound of typing. "It knows he was absent," says Ms. Carter. "It doesn't know about the wrist."

Was that the reason? She can't be sure. The dot will stay red until the list is updated in January. But there's a note next to it now, written by a person who has met him. And because of the dot, there's a place for him in the homework club on Tuesdays, if he wants it.

He doesn't, until he hears there are snacks.

## In one line

A machine that learns from the past can repeat what was unfair in it, and no machine can be fair in every way at once, so somebody has to choose, and answer for the choice.

When a streaming app guesses wrong about you, you get a bad movie. When a school does, you get a red dot. So the next time a screen makes up its mind about you, ask Mason's question. If it doesn't say, ask who can.

So far, we've been looking at what machines already decide. In a few weeks, the Johnsons are driving to Grandma Linda's for Thanksgiving, and Aunt Michelle will be there. She's read an article. Before the potatoes have gone all the way around the table, she'll put down her fork and announce that AI is going to take every job there is. Is she right? And how would you even check?
