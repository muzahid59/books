Chapter 8

# AI in the Real World

![A clinic form on a clipboard. The last line reads “AI-enhanced reading, $40,” with two empty boxes, Yes and No. A pencil points at the gap between them.](images/08-opener.png)

Jen has filled out forms like this one every year since she turned 40. Name, date of birth, insurance, any changes since last time. Then, near the bottom, a new line: *AI-enhanced reading, $40. Yes or no?*

She's a nurse. She knows that a mammogram is an X-ray of the breast, and that a doctor will look at hers for signs of cancer. What she doesn't know is what the $40 adds. Or, come to think of it, whether it takes anything away. If she says yes, does the doctor still look?

Jen is invented, but the box isn't. A company called RadNet, which runs imaging centers in several states, offers women an AI reading of their mammogram for $40.

Remember that box. In the next seven days, machines will have a say in Jen's health, Sophia's teeth, Sophia's first job, the family's credit, the price of popcorn, and what everyone looks at before bed. This is the only time anybody asks.

## Monday: the $40 box

Yes, the doctor still looks. A radiologist, a doctor who specializes in reading images, reads the mammogram either way. What the $40 buys is a second look, by software. It has learned from a huge number of earlier mammograms, the way the network in Chapter 6 learned dogs. If the software and the doctor disagree, a breast specialist steps in.

Does it work? In 2024, researchers reported on about 747,000 women screened at clinics that offered it. Among the women who paid, cancer was found 43% more often than among the women who didn't.

That sounds like an easy yes. But stop for a second, because you know enough by now to spot the problem. Who checks that box? Often, it's someone with a reason to worry, like a mother or a sister who had breast cancer. Women at higher risk were more likely to pay, so more cancer would have turned up in that group even if the software had been switched off. The researchers worked out that the AI deserved credit for about half of the difference. The rest came from who had said yes. The women who paid were also more likely to be called back for extra tests. And the researchers worked for the company that makes the software, which RadNet owns.

There's a better way to find out: don't let anyone choose. In Sweden, about 106,000 women were split into two groups by chance. In one group, two radiologists read each mammogram, which is normal there. In the other, AI scored each image first, and the score decided whether one radiologist or two would read it. It also marked suspicious spots for them. The AI group had 29% more cancers found, with hardly any more false alarms and a lot less reading for the doctors.

Even that isn't the last word. Some cancers grow so slowly that a woman would never have gotten sick from them. Find one of those, and she gets treatment she didn't need. Nobody can say yet how many of the extra cancers were that kind.

So Jen asks the woman at the desk two questions. Does a doctor still read it? And what happens if the doctor and the computer disagree? She likes the answers, and she checks yes. Someone else could hear the same answers and check no.

## Tuesday: a box around a tooth

Sophia is at the dentist, looking at her own teeth on a screen. Around one of them, near the back, is a thin colored box.

"What's that?" she asks.

"The computer thinks that's a cavity," says the dentist, leaning in. "I think it's a shadow. We'll check it again in six months."

Nobody had told her a computer was looking. If the box hadn't been on the screen, she'd never have known.

Software like this is real. In 2022, the Food and Drug Administration, or FDA, cleared a program called Second Opinion, which marks possible cavities and other problems on dental X-rays. The FDA keeps a public list of medical devices that use AI. It now has more than 1,700 entries, and about three out of four are for medical imaging.

The paperwork for Second Opinion includes a detail that's easy to miss. The software is a *second* reader, to be used only after the dentist has already looked. Why should the order matter?

A team in Germany tested what can happen when the suggestion comes first. They showed 27 radiologists a set of mammograms, each with a suggestion from an AI. The AI was fake. The researchers had written its suggestions themselves and made some of them wrong on purpose. When the suggestion was right, the most experienced radiologists rated the image correctly 82% of the time. When it was wrong, that dropped to 46%. For the beginners, it went from 80% to 20%.

These were doctors, and some had years of practice with mammograms. A wrong answer, given first and with confidence, pulled them along. "A human makes the final decision" is a good rule. It works better when the human looks first.

## Wednesday: Olivia would like to know your availability

Sophia wants a job. She fills out an application for the McDonald's near school, and a chat window opens. It's friendly. Its name is Olivia.

Olivia is real, and it's not a person. It's a chatbot that many McDonald's restaurants use for hiring. It asks for your name, your phone number and the hours you can work. At some restaurants, it then sends you to a personality test, where you read short phrases and pick "Me" or "Not Me." One of the phrases is "enjoys overtime."

"Do I enjoy overtime?" Sophia calls out.

"You've never had a job," says Mason.

"You do today," says Mike, who runs a store and has read a lot of applications.

She picks "Me." What does the test do with that answer? Does it move her up a list? Is there a list? It doesn't say.

There's one thing she might have liked to know. In June 2025, two security researchers got into the system behind Olivia. The username was 123456. So was the password. From there, they found a way to reach chat records with names, email addresses and phone numbers, from as many as 64 million applicants by their count. They looked at only a handful and reported the problem, and it was fixed within about a day. The company behind Olivia said nobody else had gotten in. The problem had nothing to do with how smart the AI was. But every machine that decides about you has to keep your information somewhere.

## Still Wednesday: what the résumés taught

Olivia itself mostly collects answers and sets up interviews. Other hiring software scores your résumé. The best-known example was never supposed to be public.

In 2014, a team at Amazon started building a tool to read résumés and rate each person from one to five stars, a bit like the products on its site. The news agency Reuters told the story in 2018. To learn what a good applicant looked like, the models studied 10 years of résumés sent to the company. Most of them had come from men, because most people in tech were men.

You can probably guess what they learned. By 2015, Amazon had noticed that the ratings for technical jobs weren't fair to women. The tool marked down résumés that included the word "women's," as in "women's chess club captain." It marked down graduates of two women's colleges. It liked words such as "executed" and "captured," which turned up more often on male engineers' résumés.

![Two nearly identical résumés, drawn as an illustration. One says “Chess club captain.” The other says “Women's chess club captain,” with the word “Women's” circled in red and a yellow label: marked down.](images/08-resumes.png)

Nobody told it to do that. It was asked to find the pattern in the past, and that was the pattern. Amazon changed the programs so that they ignored those particular words. But a machine that can't use one clue may find another that points the same way, and nobody could promise it wouldn't. The project was shut down by early 2017. Amazon said its recruiters never used it to evaluate candidates. It didn't dispute what Reuters had been told: that they had looked at its suggestions.

Now compare that with a company called iTutorGroup, which hired online tutors. According to the US government, its software automatically turned down women who were 55 or older and men who were 60 or older. One woman, the government said, was rejected, applied again with a later birth date, and got an interview. In 2023 the company agreed to pay $365,000 to settle the case. It denied doing anything wrong.

From the outside, those two stories look alike: a computer said no. Inside, they're opposites. Amazon's tool learned something that nobody had asked for. The tutoring company's software, the government said, had been programmed to do it. That's a rule, like the thermostat in Chapter 1. So when somebody says "the algorithm did it," there's a good next question: did it learn that, or did someone write it down?

Either way, software reaches further than any one person. A bad manager can be unfair to a few hundred people. A bad program can make the same mistake everywhere at once. That worry is in court right now: job seekers over 40 allege that AI screening tools made by a company called Workday worked against them because of their age. Workday, which has since bought the company behind Olivia, denies it, and no court has decided who's right.

Sophia checks her phone at dinner. Nothing from Olivia.

## Thursday: eight seconds

Thursday starts well. Jen's mammogram is all clear.

Then the mechanic calls. The car needs a new transmission, and it's going to cost $5,000. So Jen opens her credit card app and asks the bank to raise her limit, the most the card will let her borrow, by $5,000. She counts, out of curiosity. Eight seconds.

*Good news! You're approved for an additional $1,500.*

Last month, Mike asked for $5,000 on his own card, from the same bank, and got all of it. Same house. Same tax return. And of the two of them, Jen is the one who's never late with a bill.

She takes the $1,500, and then she calls. The man on the phone is kind, and he can see exactly what she sees: the number.

The Johnsons' numbers are invented, but in 2019, something like this became national news. A tech entrepreneur announced on Twitter that Apple's new credit card had offered him 20 times the limit it offered his wife, though they filed their taxes together. When he asked why, customer service couldn't tell him. Other couples said something similar had happened to them, including one of Apple's own founders. Was the card unfair to women?

New York State's financial regulator spent more than a year finding out. It went through data on nearly 400,000 applicants and found no unlawful discrimination. For everyone who had complained to it, the bank could point to the reasons: a debt, a missed payment, a lower credit score, which is a number that sums up how someone has handled borrowed money. Couples share a kitchen and a tax return, but each of them has a separate credit history. If the mortgage is only in one person's name, only that person gets credit for paying it.

So the machine was cleared, and people were still right to be upset. The reasons existed. Nobody had told them. The regulator criticized that, too.

And who should they have asked? The ads said the card was "created by Apple, not a bank." The decisions were made by a bank, Goldman Sachs.

There's a gap in the law here, and it's easy to miss. If a lender turns you down, US law says you have a right to the reasons. If it says yes to less than you asked for, and you take it, it usually doesn't have to explain anything. Jen got good news, so the bank probably doesn't owe her a reason.

## Friday: what does popcorn cost?

Movie night needs popcorn. Jen adds a box to her grocery order. It's $4.29, and she doesn't think about it. Why would she? That's what popcorn costs.

But is it? In September 2025, a think tank and the magazine *Consumer Reports* asked 437 volunteers to shop on Instacart, the grocery delivery app. In each test, everyone put the same items from the same store in their carts at the same time, and took screenshots of the prices. Not every set was complete enough to use, but in the 193 that were, about three out of four items had more than one price. In Seattle, the same box of Wheat Thins was $3.99 for some people and $4.89 for others.

![Two phones showing the same box of crackers from the same store at the same time. One price is $3.99. The other is $4.89.](images/08-prices.png)

What was going on? An experiment. Instacart owned software, sold to stores as AI, that showed different prices to different shoppers and measured what they did. It's a cousin of the trial and error in Chapter 4: try something, see what it earns, try something else. Mason does that with a video game. Here, the thing being poked to see what it does is you.

Instacart said the prices were assigned at random, not based on anyone's personal data, and that most customers saw the standard price. But its own web page for stores had said this: "End shoppers are not aware that they're in an experiment." Two weeks after the results came out, Instacart ended the price tests.

When Uber charges more in the rain, at least the app shows you a price before you say yes. What bothered people about the crackers was that they couldn't see it happening. You can't object to a price if you don't know there's another one.

Jen's popcorn arrives. The movie is fine. The popcorn is gone before the opening credits are.

## Saturday: five points for a heart

On Saturday morning, Sophia watches one video of a man restoring a rusty frying pan. It's strangely calming. By Saturday night, YouTube has a whole row for her: a rusty axe, a rusty lamp, a rusty waffle iron.

"Since when do you like waffle irons?" asks Mason.

"Since this morning, apparently."

Across the room, Jen is on Facebook. On Thursday she put an angry face on a neighbor's post about a stolen package. Now her feed is full of stolen packages. She's starting to think it's a crime wave.

Neither of them picked what's at the top of the screen. In 2018, a YouTube executive said that more than 70% of the time people spent watching came from videos YouTube had recommended. I couldn't find a newer number from the company. But think about what it means. We say "I watched YouTube last night." Most of what we watched, YouTube had put in front of us.

To put thousands of posts or videos in order, a feed needs a way to keep score. We can't see most of those scoring systems, but in 2021, internal documents showed part of how Facebook's had worked. Starting in 2017, an emoji reaction, such as a heart, a laughing face or an angry one, counted five times as much as a plain like. The thinking was simple. If a post makes you feel something, you'll probably want more like it, and you'll stay.

Then Facebook's own data scientists found that posts that drew a lot of angry faces were more likely to contain false or nasty content. The company cut the points for reactions more than once, and in 2020 it set the angry face to zero. According to the documents, people then saw less misinformation and less disturbing content. And they used Facebook just as much as before.

You've seen this in Chapter 4, too. The boat in the racing game went around in circles because circles paid. The feed wasn't trying to make anyone angry. Anger scored.

**Think about it**

*Open an app with a feed and look at the first 10 things it shows you. If a stranger saw only those 10, what would they think you're like? What would they get right? And what do you care about that isn't there at all?*

## Sunday: who decided?

On Sunday morning, Jen has coffee and nothing to fill out. Here's the family's week.

| What happened | Who decided | Did they know a machine was involved? |
|---|---|---|
| Jen's mammogram was read | A radiologist, with AI as a second reader | Yes. She was asked, and she paid |
| A tooth got a box around it | The dentist, who disagreed with the software | Only because Sophia saw the screen |
| Sophia applied for a job | Not clear | She knew about the chatbot, but not what happens to her answers |
| Jen got $1,500, not $5,000 | The bank's software | She could tell from the eight seconds. Nobody said so |
| Popcorn was $4.29 | The store, maybe with help from software | No |
| Two feeds were put in order | A ranking system | Sort of. Nobody thinks about it |

None of these machines is a villain. One may catch a cancer early. One gets people a job interview without weeks of phone calls. The one behind Apple's card was checked and cleared. But go down the last column, and you'll find only one clear yes.

You can't check a box for every machine in your life, and you wouldn't want to. But when a decision matters, three questions will get you a long way. Did a person or a machine decide this? What did it look at? And who can I ask if it's wrong?

Jen thinks about calling the bank again. Sophia checks her phone.

*Hi Sophia! It's Olivia. Are you free for an interview on Tuesday at 4:30?*

She'll never find out whether "enjoys overtime" had anything to do with it.

## In one line

Machines already have a say in your health, your money, your work and your attention, and that's often useful, but they rarely tell you they were involved, or why they chose what they chose.

Amazon's tool didn't hate anybody. It learned from the past and repeated it. So what would a *fair* machine look like, and who gets to say? On Monday morning, a counselor at Mason's school asks him to stop by. He's puzzled. He gets B's. He hasn't done anything, at least not recently. But on a list he's never seen, next to his name, there's a red dot.
