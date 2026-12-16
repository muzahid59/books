Chapter 1

# What Is a Decision?

[Insert diagram: a car at a suburban intersection in the morning, next to a phone map showing a red stretch of road and a blue route to a school]

It's 7:41 on a Tuesday morning. Mike Johnson is standing by the front door with his car keys, and Sophia is hunting for her other shoe. Mike opens Google Maps and taps "School," saved there since her first week of 9th grade. A blue line appears, snaking past a red stretch on Elm Street. Underneath it says: **19 min**.

"Nineteen?" says Sophia, who has her learner's permit and suddenly cares about these things. "Yesterday it said fourteen."

Small moment. But two decisions just happened. A machine made one: out of all the possible routes, which one to draw in blue. Mike made the other: leave now, not in 10 minutes. And behind both decisions sits a single number: *19 minutes*. No person worked out that number. An AI did, for a Tuesday morning it had never seen before, and it was probably close. How? That's the question of this chapter.

## What is a decision, anyway?

So what counts as a decision? A simple version: **a decision is choosing between options, using what you know.**

Look at Mike's morning. His options: leave now or leave later, highway or back roads. What he knows: the time, where the school is, when the first bell rings, and which roads the map has painted red. He weighs the options against what he knows, and he picks one. That's a decision.

People decide with a mix of reasoning, experience and feelings. Last Tuesday, Mike spent 20 minutes stuck behind a garbage truck on Elm Street, and that memory nudges him too. Sometimes it nudges him the wrong way.

A machine has no feelings, and it doesn't remember things the way we do. But there's one job it can get very good at: digging through a huge pile of past examples, spotting what repeats, and using that to choose well in a situation it has never seen. That job is called *learning*, and it's what separates modern AI from the computer programs of the past.

**Think about it**

*Think of three decisions you made today. What information did you use for each one? What would have changed your mind?*

## Rules versus learning

There are two big ways to get a computer to make decisions.

The first way is to write rules. "If this happens, do that. If that happens, do this." A step-by-step recipe a computer follows is called an **algorithm**, and for most of computing history, people wrote every step by hand. Plenty of machines still work this way.

Take the basic thermostat on the wall. About 9 in 10 American homes have a thermostat, and the basic kind has no intelligence inside it at all, just a rule. If the room drops below the temperature you set, turn on the heat. When it climbs back up, turn the heat off. That's it. It doesn't know who's home, what the weather will be tomorrow, or that Grandma always feels cold. It doesn't need to. The rule is simple, reliable and never changes. (Some newer smart thermostats do learn. That's the other kind of machine, and we're getting there.)

Now try writing a rule like that for traffic. The obvious one is distance divided by speed. Say Sophia's school is 6 miles away and the speed limit is 35 miles an hour. That works out to about 10 minutes, every single time. Here's what actually happens on the same drive (these numbers are made up, but you'll recognize them):

| When | The rule says | It really took |
|---|---|---|
| Saturday, 7 a.m. | 10 minutes | 10 minutes |
| Tuesday, 7:45 a.m. | 10 minutes | 19 minutes |
| Friday, 3:15 p.m., in the rain | 10 minutes | 31 minutes |
| A weekday, right after school lets out | 10 minutes | 24 minutes |

The rule is right exactly once: early on a Saturday, when everyone else is asleep.

Grandpa Bob has his own rule: "Never take the highway after four o'clock." He's right most days. Then one afternoon a crash closes his favorite back road, and he sits there for 40 minutes, completely sure he made the smart choice. People can be rule machines too. The Johnsons' Friday movie night runs on one: "PG-13 or under, and it has to end by ten." That rule narrows things down, but it can't tell them which of the 400 movies left they'll actually enjoy.

So add more rules? "On school mornings, double it. If it rains, add half again. If there's a football game…" But what about a crash? A water main break? A brand-new traffic light? Road work that starts next week? The list of rules never ends, and sooner or later, one day will come along that none of them covers.

That's why there's a second way: **learning**. Instead of writing rules, you show the computer thousands, then millions, of real trips: which day, what time, which road, how long it took. Then you let it find the patterns itself. This is called **machine learning**. Nobody ever told the machine "Elm Street is slow on school mornings." It worked that out from the data.

Google explained in 2020 how Maps does this. It combines two things: how fast traffic has moved on each road at each time of day in the past, and what traffic is doing right now. From those two, machine learning predicts what will happen next. Google says its estimates have been "consistently accurate for over 97% of trips," though it doesn't say how close counts as accurate.

## Data, pattern, prediction

Almost every AI, from a spam filter to a chatbot, runs on the same three things. The drive to school has all three.

**Data** is raw information: numbers, words, pictures, sounds, anything that can be recorded. For traffic, a lot of the data comes from our pockets. Back in 2009, Google explained that phones with location turned on send "anonymous bits of data back to Google describing how fast you're moving." If hundreds of phones on Elm Street are barely moving, that's a jam. Whether you've thought about it or not, your family's phones are probably part of that data. (We'll come back to that near the end of the book.)

Here's how you can tell that Maps is watching phones, not cars. In 2020, an artist in Berlin named Simon Weckert loaded 99 secondhand phones, all running Google Maps, into a little red handcart. Then he walked slowly down empty streets, pulling the cart behind him. On Google Maps, those streets turned red: a traffic jam, with no traffic. Google's reply was good-natured: "we haven't quite cracked traveling by wagon." The machine never saw a single car. It only saw 99 phones moving at walking speed, and believed them.

A **pattern** is something in the data that happens again and again. Traffic near schools is slow on weekday mornings. Saturday mornings are clear. When it rains, everything turns red. Nobody wrote these down. They show up on their own in years of data.

A **prediction** is using a pattern to say what's likely to come next. "It's Tuesday, it's 7:41, Elm Street is already slowing down, so this drive will take about 19 minutes." The number on Mike's phone was a prediction. And on top of that prediction sat two decisions: the machine's blue line, and Mike's "let's go."

One more thing. Patterns don't last forever. Remember spring 2020, when everything shut down? Google reported that traffic around the world dropped by up to 50%. Overnight, "Elm Street is slow on school mornings" stopped being true, because there were no school mornings. So Google changed Maps to trust the most recent two to four weeks of traffic more than the years before. A machine doesn't learn once and stop. When the world changes, it has to learn again.

[Insert diagram: Data → Pattern → Prediction cycle. Data: thousands of phones reporting their speed. Pattern: Elm Street slows on school mornings. Prediction: 19 minutes to school. New data keeps flowing back in.]

Data. Pattern. Prediction.

## A little history: from the thermostat to ChatGPT

The question "can machines think?" isn't new. In 1950, the British mathematician Alan Turing opened a famous paper with exactly that question. A few years later, a group of American researchers wrote a proposal for a summer workshop at Dartmouth College, held in 1956. In it, they gave the field its name: "artificial intelligence."

For decades after that, AI mostly followed rules, like a thermostat, only much bigger and more complicated. In 1997, IBM's Deep Blue beat the world chess champion, Garry Kasparov. But Deep Blue didn't learn chess the way you would. It used brute force, checking about 200 million chess positions every second. Rule machines like that were brilliant inside their own little world and fell apart the moment they stepped outside it, the way "distance divided by speed" falls apart on a rainy Friday.

The big turn came when researchers stopped trying to write intelligence down and started trying to teach it. In the 2010s, three things came together: enormous amounts of data (thanks to the internet and smartphones), much faster computers, and **deep learning**, a way of building learning machines out of many layers of simple math, loosely inspired by the brain. (We'll open one up in Chapter 5.) In 2012, a deep learning program called AlexNet, trained on two off-the-shelf video-game graphics cards, entered a contest for recognizing objects in photos. It missed on 15.3% of the photos, even allowed five guesses for each. The next-best program missed on 26.2%. Within a few years, computers got much better at recognizing faces and understanding speech.

These names are easy to mix up, so here they are in one place. **AI** is the biggest umbrella: any way of making a machine act smart. **Machine learning** is one path under that umbrella, where the machine learns from data. **Deep learning** is one method within machine learning.

Then, in late 2022, ChatGPT arrived. In 2023, 18% of American adults told the Pew Research Center they had used it. By 2025 it was 34%, nearly double. For the first time, millions of people were talking every day to a machine that had learned from data instead of following rules.

## Whose data?

One question will follow us through the rest of this book: *whose data did the machine learn from?*

For Maps, part of the answer is you: your family's phones, quietly reporting their speed as you drive. For chatbots, it's mostly text from the internet, and most of that text is in English. When OpenAI trained GPT-3, the forerunner of the model ChatGPT launched with, about 93% of the words it learned from were English. That's one reason these tools often work best for people whose lives look like the data they learned from, and worse for everyone else. We'll come back to that question in almost every chapter.

## In one line

A decision is choosing between options using what you know, and modern AI makes its choices by learning patterns from data, not by following rules someone wrote down.

And that Tuesday drive? Halfway down Elm Street, a school bus broke down in the right lane. The 19 minutes turned into 27, and Sophia slid into first period eight minutes late. Predictions go wrong too, because a machine only knows what it has seen before. What a machine learns from decides how right it can be.

So what do we show a machine, and how does it learn from it? The most familiar way looks a lot like school: a teacher shows examples and tells you the right answers. Type "dog" into the search bar of Sophia's camera roll, and up comes Biscuit: on the couch, in the snow, at the door at 3:40. Also, for some reason, a fuzzy bath mat. Sophia never told her phone which photos show a dog. So who did?
