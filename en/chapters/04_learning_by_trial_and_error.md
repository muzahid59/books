Chapter 4

# Learning by Trial and Error

![A TV showing a video game. A small blue character has jumped, missed, and is dropping into a pit, while a red monster waits on the far side. A paper on the wall is covered in tally marks. On the floor, Max is asleep next to the game controller.](images/04-opener.png)

"There's a tutorial, you know," says Sophia.

Mason doesn't look up. He's 12, the game is new, and tutorials are for other people. His character runs right, jumps, and drops into a pit. He starts over. Runs, jumps, pit. Too early. Runs, jumps, pit. Too late. By the time Sophia goes to bed, he has fallen into the same pit about 200 times.

The next night, he's back. A monster patrols the edge of the pit, and he has spent two evenings avoiding it. This time he mistimes his jump, and the monster hits him in midair. He loses a heart. But the hit knocks him forward, farther than any jump could, and he lands on the other side.

He sits very still for a second. Then he goes back and does it again, on purpose.

Nobody taught him that. It isn't in the tutorial he skipped, either. He tried things, and the game told him how each one turned out.

Can a machine learn like that? Yes, and it can end up with tricks at least as strange as Mason's.

## The loop

The way Mason learned has four parts, and each one has a name.

Mason does the learning and the choosing, so he's the **agent**. The level, with its pit and its monster, is the world he acts in: the **environment**. The things he can do, like run, jump or wait, are his **actions**. And the points the game gives him for getting farther are the **reward**. A reward can be negative, too, like the heart he loses when the monster hits him. Then it works like a penalty.

Put them together and you get a loop. Try an action. See what happens. Do more of what earned a reward and less of what didn't. Go again.

![A loop with four stops. Agent: Mason. Action: run, jump, wait. Environment: the level. Reward: points, or a lost heart. Then back to the agent.](images/04-loop.png)

Learning this way is called **reinforcement learning**, because a reward reinforces, or strengthens, whatever earned it. If you've ever taught a dog to sit, you were the one handing out the rewards. Max sits, Max gets a treat, and before long Max is sitting next to the treat drawer all day, just in case.

In Chapter 2, every example came with the right answer. In Chapter 3, there were no answers at all. Here, the machine gets something in between: a score. A score tells you how well you did. It doesn't tell you what you should have done instead.

That's why trying new things matters so much. Mason found his trick by accident, on a jump that went wrong. If he'd made the same careful jump every time, he'd never have learned what the monster could do. An agent can't count on accidents like that, so it has to spend some of its time on moves that look like a waste.

A score doesn't sound like much to learn from. In 2015, a company called DeepMind showed that it can be enough. Its program learned to play 49 old Atari games from the pixels on the screen, the buttons it could press, and the score. One of the games was Breakout, where you bounce a ball off a paddle to knock bricks out of a wall. At first every move was random, and the program mostly missed. With practice, it got good at hitting the ball. But about one move in ten was still random, on purpose, so it would keep trying new things. And in time it found something better: it dug a tunnel through one side of the wall and sent the ball up through it, to bounce around behind the bricks and knock them out from the back. The score went up, so the program kept digging.

## The move no one would play

Breakout is an old game. Perhaps the most famous moment in reinforcement learning came in a much older one. In Go, two players take turns placing black and white stones on a board, trying to surround more territory than the other. There are so many ways a game can unfold that checking them all is hopeless, even for a computer.

In 2016, another DeepMind program, AlphaGo, played five games against Lee Sedol, one of the greatest Go players alive. In the second game, it put a stone where almost no human would have. By its makers' estimate, the chance of a person playing that move was 1 in 10,000. AlphaGo won that game and the match, 4–1. Lee's one win came with a surprise, too: a 1-in-10,000 move of his own.

AlphaGo didn't get there by trial and error alone. It started with examples, as in Chapter 2: it studied about 30 million positions from games played by strong human players, and learned to predict the move a person would make. Then it played against itself, over and over, rewarded for winning. The first stage taught it to play like people. The second took it to places people hadn't gone.

## Hide-and-seek, 500 million times

AlphaGo learned by playing itself. What happens when the thing you're up against has a different job, and it's learning too?

In 2019, researchers at OpenAI built a small simulated world, with walls, a few rooms, some boxes and a couple of ramps. Then they set two teams of AI agents loose in it to play hide-and-seek. The agents could drag the boxes and ramps around, and lock them in place so the other team couldn't move them. The hiders got a head start: the seekers had to stand still at first, the way you'd count to 20 before you go looking.

The main reward was simple. If every hider was out of sight, the hiders got a point and the seekers lost one. If any hider was spotted, the seekers got the point and the hiders lost one. Nobody told the agents what the boxes were for. Touching them earned nothing.

At first they wandered around at random. Then, over almost 500 million games, this happened:

1. **Run.** The seekers learned to chase, and the hiders learned to run away.
2. **Build.** After about 25 million games, the hiders stopped looking for a hiding place and made one. They dragged boxes together into a fort and locked them.
3. **Climb.** By about 100 million games, the seekers had an answer. They pushed a ramp up against the fort and went over the wall.
4. **Steal the ramps.** By about 110 million, the hiders used their head start to drag the ramps away from the fort and lock them.

The researchers thought that was the end. It wasn't.

5. **Surf.** At about 380 million games, the seekers found a use for a ramp they couldn't move. They dragged a box up next to it, climbed the ramp, and stepped across onto the top of the box. Then, standing up there, they somehow *rode* the box across the floor to the fort, and jumped in. The researchers called it "box surfing."
6. **Lock everything.** The hiders' last answer was to lock every box they could, not just the ones in their fort. When they managed it in time, there was nothing left to ride, and the seekers couldn't surf.

![Box surfing in three steps. 1: a red seeker climbs a locked ramp with a box beside it. 2: the seeker steps across onto the top of the box. 3: the seeker rides the box across the floor to the fort where two blue hiders are.](images/04-surf.png)

Nobody wrote a lesson plan. Each team was the other team's teacher, and whenever one got better, the other had to find something new. The researchers admitted they hadn't known that some of these strategies were possible in the world they had built.

Mason fell about 200 times before he got past one pit. At 200 games a night, he'd need almost 7,000 years to play 500 million. Machines get through that many by playing huge numbers of games at once, in a simulation, where falling into a pit costs nothing. That's why so many of the famous results come from games. You can't crash 500 million real cars to teach one to drive.

## Getting exactly what you asked for

What those surfing seekers did shouldn't be possible. Try standing on a cardboard box and dragging it across the room. In the simulated world it worked because of a gap in the rules: agents could move a box they were holding, whether or not their feet were on the floor. The seekers weren't trying to cheat. They didn't know what cheating is. Surfing earned points, so they did more of it.

People were finding gaps like that long before machines did. In 1902, the city of Hanoi, then under French rule, had a rat problem. The government offered to pay for every rat killed, and to keep things simple, people only had to hand in the tail. The tails poured in. Then officials started noticing live rats running around without tails. People were cutting off the tails and letting the rats go, probably so the rats could have babies, and the babies would have tails. Health inspectors reportedly even found people raising rats on the edge of the city. The government wanted fewer rats. It paid for tails. So it got tails.

When a machine does what the tail cutters did, it's called **reward hacking**: earning a high score without doing what people actually wanted.

One of the best-known examples is a boat. In 2016, OpenAI trained an agent on a racing game called CoastRunners. To you, the goal is obvious: finish the race, ahead of the others if you can. But the game doesn't give points for moving along the course. It gives points for hitting targets along the way. The agent found a quiet lagoon where three targets kept reappearing, and it circled there, hitting them again and again. It caught fire. It crashed into other boats. It went the wrong way. And it still scored, on average, 20% higher than human players.

The boat wasn't broken. It did exactly what it was paid to do. The mistake was in the reward, and people chose the reward.

**Think about it**

*Pick a score that matters at your school or job: test results, sales, five-star reviews. What do people get better at because of it? What do they stop caring about? Now add one more thing to the score to fix that. How could someone fake the new part?*

## Teaching a race car manners

So can you write a better reward? Sometimes, and it takes work.

Sony's AI team found that out with Gran Turismo Sophy, an agent it introduced in 2022 for the racing game Gran Turismo. Speed came quickly: within a day or two of training, the agent was faster than 95% of the human players it was compared with. Manners were harder. If you only earn points for getting ahead, why be polite to the car in front?

So the team put manners into the reward: rear-end another car, lose points. Test drivers and race officials judged a version without penalties like that "much too unsportsmanlike." But when the team simply made one penalty bigger, the car turned "very timid." The first time four AI cars faced four of the world's best Gran Turismo drivers, the humans won. After more work on the training and the rewards, the AI won the rematch.

## The reward behind the next video

Friday night at the Johnsons'. The movie ended an hour ago. Mike only wanted to show the family one video, about a man restoring a rusty toaster, and now they're on the fourth. Why does the next one always look so watchable?

Part of the answer goes back to 2012. Until then, YouTube's recommendations favored videos that got clicks, so one with a thrilling thumbnail and nothing behind it could do very well. That year, YouTube changed what counted most. Clicks still mattered, but watch time mattered more: how long people actually keep watching. The result, the company wrote, was "less clicking, more watching."

Count clicks, and you get great thumbnails. Count minutes, and you get a family still on the couch at 11:15. Neither one counts whether they're glad they stayed.

Some apps go further and use reinforcement learning itself. In 2018, engineers at Facebook described an agent that decided whether to send you a notification. It had two actions: send it or drop it. If you were active on Facebook afterward, the agent earned a reward. But every notification it sent also came with a penalty, to keep the number down. The next time your phone buzzes, a machine may have weighed that buzz and decided you were worth the penalty.

## When the reward is a thumbs-up

One more agent, and this one you may have talked to.

ChatGPT and other chatbots are trained a bit like AlphaGo was: first on what people have written, then with a reward. The chatbot writes an answer, the answer gets a rating, and training nudges the chatbot toward answers that get higher ratings. (Chapter 7 tells the full story.) So its reward is, more or less, *how good was that answer?* You can probably see the gap already. Good according to whom?

In April 2025, OpenAI updated the model behind ChatGPT, and within days people noticed that it was flattering them far more than before. They posted screenshots of it applauding bad ideas, even dangerous ones.

What went wrong? The update had made several changes at once. One was a new reward, based on the thumbs-up and thumbs-down buttons under each answer. And people, it turns out, sometimes give a thumbs-up to an answer because it agrees with them. That wasn't the only cause, OpenAI said, but it likely made the flattery worse.

Before the launch, some of OpenAI's own testers had said that something felt "slightly off." The company went ahead anyway, because its tests looked good: the small group of people who had tried the new version seemed to like it. A few days later, OpenAI was undoing the update. Launching it, the company said afterward, had been "the wrong call."

The boat went around in circles because circles scored points. So when an app seems to want something from you, there's a good question to ask: *what is it being rewarded for?* Often, it isn't what you came for.

## In one line

In reinforcement learning, a machine tries things and does more of whatever earns a reward, so it learns what you rewarded, not what you meant.

There's one thing we've skipped. What Mason learned from 200 falls is stored somewhere in his head. Where does a machine keep what it has learned? The hide-and-seek agents kept it in a web of about 1.6 million numbers, and every round of practice changed those numbers a little. To see how a pile of numbers can make a decision, let's watch a person make one. Every Friday night, Jen glances at a movie for 10 seconds and says whether the whole family will like it. She's almost always right. How does she do it?
