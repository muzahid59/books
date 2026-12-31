Chapter 3

# Finding Patterns on Its Own

![From the back seat of a car: two front seats, the road ahead, and a phone in the cup holder. The text on it reads: Did you attempt a $489.99 purchase in Phoenix? Reply YES or NO.](images/03-opener.png)

Three hours into the summer drive to Grandma Linda's, Mike is at the wheel, Jen is asleep in the passenger seat, and Sophia is in the back with Mason, bored enough to watch the cup holder. Jen's phone lights up:

*Did you attempt a $489.99 purchase in Phoenix? Reply YES or NO.*

The Johnsons are nowhere near Phoenix. Sophia leans forward and pokes her mom awake. Jen reads it twice, types NO, and a minute later her credit card is frozen. A new one will be waiting in the mailbox when they get home.

It's a common moment. About 8 in 10 American adults have a credit card, and 16% of adults said in 2025 that they'd had credit card fraud in the past year. But think about what the bank just did. Nobody ever sat down and labeled each of Jen's purchases "normal." Banks do learn from fraud that customers have reported in the past, and real systems mix several kinds of learning. But no one wrote down what Jen's ordinary week looks like. Her bank has millions of customers, yet its system decided that this one purchase wasn't like her. How did it know what's normal for Jen?

In Chapter 2, every example came with an answer: dog, not dog. That's supervised learning, and it needs people to supply labels, which takes time and money. For a lot of questions, there's no label to give at all. Nobody knows ahead of time what "normal" means for each of millions of cardholders, or which accounts belong to a fraudster. So the machine has to work without answers. It gets raw data and finds the patterns hiding in it by itself. That's called **unsupervised learning**.

## Groups nobody named

Here's a slice of Jen's card statement for June (made up, but probably a lot like one you've seen):

| Day | Where | Amount |
|---|---|---|
| Sun, June 1 | Grocery store, near home | $142.18 |
| Tue, June 3 | Streaming service | $15.49 |
| Wed, June 4 | Gas station, near home | $48.20 |
| Sat, June 7 | Gas station, near home | $51.75 |
| Sun, June 8 | Grocery store, near home | $156.02 |
| Wed, June 11 | Gas station, near home | $44.90 |
| Sat, June 14 | Gas station, near home | $49.30 |
| Sun, June 15 | Grocery store, near home | $131.67 |

You can see the groups right away. Big grocery trips on Sundays. Gas twice a week, always around $50. One small charge early in the month. Now imagine you couldn't read the names of the stores at all, only the day, how far from home, and the amount. You'd still see the clumps. The Sunday purchases sit close together: same day of the week, near home, similar amounts. The gas purchases form a second clump. The streaming charge looks lonely here, but it comes back every month, so over a year it makes a third.

That's what a machine does with the data, across years of purchases instead of two weeks. It never learns the word "groceries." It just notices that certain purchases sit close together, and it puts them in a group. Finding things that belong together, with no one telling you what the groups are, is called **clustering**, and each group is a **cluster**. Banks don't publish exactly how their fraud systems work. But building a picture of "normal" out of unlabeled data is at the heart of the idea.

## The taste nobody could name

Banks aren't the only ones looking for patterns that no one has described. It happens on the Johnsons' Friday movie night, too.

In 2006, Netflix made a public offer: $1 million to anyone who could make its rating predictions 10% more accurate. It released about 100 million real ratings, with the names removed, and thousands of teams went to work. In 2009, a team formed by several former rivals finally won.

Here's one core part of how the winners did it. The model's job was to predict how each person would rate movies they hadn't seen. The stars people had already given were its answer key, as in Chapter 2. What it didn't get was any description of the movies: no genres, no actors, no directors. So it invented its own, a short list of hidden scores for every film, with a matching list for every viewer.

Picture one of those scores as a slider (this example is made up). At one end are big crowd-pleasers, at the other end quiet dramas. A superhero movie sits far toward the crowd-pleaser end. Sophia, who will watch any superhero movie twice, sits there too. Mike, who falls asleep during explosions, sits near the quiet end. When a viewer and a movie sit near the same spot on most of the sliders, the model predicts a high rating. It's not sorting viewers into neat groups. It's placing everyone, and every movie, somewhere on each slider.

The model couldn't say what its sliders meant. When the researchers looked, some of them lined up with things a person could name, like a split between mainstream hits and quirky, critically acclaimed films. Others didn't match any label a person would use. The model had found real patterns in human taste, and some of them don't have names.

**Think about it**

*If you had to describe your own taste in movies or music with just two or three sliders, what would they be? Would a machine that only saw what you watched, and never asked you, find the same ones?*

## The one that doesn't fit

Back in the car, Jen is still annoyed. Here's what the bank saw.

Every one of her purchases had landed in a familiar cluster: Sunday groceries, gas twice a week, the monthly streaming charge. Then a $489.99 purchase at an electronics store in Phoenix. Wrong place, wrong amount, nothing like it before. It didn't fit any of her clusters. Something that doesn't fit the pattern is called an **anomaly**, and searching for those is **anomaly detection**.

The clever part is what the system didn't need. It didn't have to be shown every trick fraudsters use. It only needed to know what Jen's normal looks like. Anything far enough outside that normal is worth a question, even a kind of fraud nobody has seen before.

Here's an easy way to keep the two ideas apart. Clustering asks, *"Which of these are alike?"* Anomaly detection asks, *"Which one isn't like the others?"*

![Jen's purchases as dots. On the left, clustering: three separate clumps for groceries, gas and streaming. On the right, anomaly detection: the same three clumps, and one yellow dot far away from all of them, labeled “Phoenix, $489.99.”](images/03-cluster.png)

You've probably met anomaly detection on your own phone. Sign in to an app on a new laptop, and a message pops up on your phone: *New sign-in. Was this you?* The app knows which devices you usually use, and this one isn't among them.

Anomalies matter for movie night too. Picture the evening a visiting six-year-old cousin watched three hours of cartoons on the Johnsons' account. That evening doesn't fit the family's taste at all. A system that spots the anomaly can set it aside. One that counts it like any other night will fill the home screen with cartoons for a week.

## How to hide from a pattern-finder

Now flip it around. Say you're the fraudster. How would you hide from a machine that looks for anomalies?

A man named Michael Smith had an answer. According to federal prosecutors, he got hold of hundreds of thousands of songs made with AI, then used bots (automated accounts) to stream them billions of times on services like Spotify, Apple Music, Amazon Music and YouTube Music. Every stream paid a tiny royalty, usually a fraction of a cent. But one song suddenly getting millions of plays from nowhere would stand out like the Phoenix purchase. So, in prosecutors' words, he "spread his automated streams across thousands of songs to avoid anomalous streaming as to any single song." In one of his own emails, he wrote, "we need a TON of content with small amounts of Streams." It worked for years, and it brought in millions of dollars. In 2026, he pleaded guilty and was sentenced to 18 months in prison.

Smith was hiding from a pattern-finder that watches each song. Another kind watches the accounts. Accounts used for fraud tend to move together, because one person is controlling all of them.

In 2013, researchers at Facebook and Carnegie Mellon University described a detector called CopyCatch, built to catch people who buy likes for their pages. It looks for groups of accounts that like the same set of pages within the same window of time. Real people's likes are scattered: one person likes a band in the morning, someone else likes a bakery at night. Bought likes come in lockstep. No one told CopyCatch which likes were fake. It simply found tight clusters of accounts behaving the same way. When the researchers looked closely at 22 groups picked at random from what it had caught, all 22 turned out to be fraud. Some were fake accounts. Most were ordinary people's accounts, liking pages without their owners' say, usually because of a malicious browser extension.

## When normal people look strange

So is everything unusual a crime? Back to the road trip.

Two days later, still on the road, the Johnsons stop for gas three states from home. Jen's new card is on its way to a mailbox they won't see for a week, so Mike pays with his. Declined. Nothing is wrong with his card. He has just never bought gas in this town before, at this hour, this far from home. To his bank's system, he looks like an anomaly. In a way, he is. He gets a text, replies YES, and the second try goes through. Back in 2014, in one industry survey, 15% of cardholders said a card of theirs had been wrongly declined as suspected fraud in the past year.

This is a **false alarm**: the machine flags something as unusual, and it's perfectly innocent. You met one in the Introduction, when Max ran to the door for a delivery truck.

Sometimes a whole city looks strange at once. During the 2026 Super Bowl, New York City's water department watched demand jump in the 15 minutes after the halftime show ended. The spike was equal to 761,719 toilet flushes. A huge crowd was doing the same thing at the same moment, in lockstep, just like CopyCatch's bought likes. It wasn't fraud. The show had ended, and it was everyone's first chance to get up. A machine watching the water supply would see a giant anomaly. Only someone who knows what a Super Bowl is would know why.

## Patterns that aren't what they seem

Finding patterns without being told what to look for is unsupervised learning's great strength. It's also a danger, because the machine can't tell a pattern that means something from two things that just happen to rise and fall together.

Even a machine that has an answer key can fall for this. The famous case is about the flu. In 2008, Google launched Google Flu Trends. The idea was that when flu spreads, people search for things like "fever" and "cough," so searches could show where flu was heading before doctors' reports came in. To build it, Google compared 50 million search terms against past flu data and kept the ones that rose and fell with flu season. But plenty of things follow the same calendar and have nothing to do with the flu. The builders had to throw out search terms that tracked winter instead of illness, "such as those regarding high school basketball," as a team of researchers put it in 2014. Even after that, those researchers wrote, the first version was "part flu detector, part winter detector." Google updated it in 2009, and it went wrong in a new way: starting in August 2011, it overestimated flu in 100 out of 108 weeks. This time, the researchers mostly suspected changes to Google's own search engine.

Flu Trends had real flu numbers to check itself against, and its first version still mixed up winter and flu. A machine with no answers at all has even less to stop it.

Basketball season and flu season happen at the same time of year. That doesn't make basketball a symptom. When two things happen together, the machine finds the pattern whether or not they're connected. It takes a person to ask whether one has anything to do with the other.

## Only Jen can say

Think back to that text in the car. The bank's system flagged the Phoenix purchase, but it had to ask Jen whether it was fraud. At the gas pump, it blocked Mike's card first, and then it had to ask him, too. That's not politeness. It's the honest limit of the method.

A pattern-finder can say, *"This is unusual."* It can't say why. Maybe it's a thief in Phoenix. Maybe it's a family on a road trip, or a whole city getting up at halftime. The machine finds the clusters and the anomalies. Deciding what they mean is still a person's job: only Jen can say "that wasn't me," and only Mike can say "that was."

## In one line

Unsupervised learning finds groups and oddities in data nobody labeled, but it takes a person to say what they mean.

So far, every machine in this book has learned from a pile of data someone handed it, with labels or without. But that's not how Mason learned to beat his favorite video game. He skipped the tutorial, ran straight at the first jump, and fell into the same pit about 200 times. Then, one night, he pulled off a trick the game had never taught him. Nobody showed him any examples. He learned by trying, failing and trying again. Can a machine learn like that?
