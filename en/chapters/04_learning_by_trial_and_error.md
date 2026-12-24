Chapter 4

# Learning by Trial and Error

[Insert diagram: Mason on the living-room floor with a game controller, the TV showing a small character in midair over a pit, a tally of failed tries beside it, and Max asleep on his feet]

"There's a tutorial, you know," says Sophia.

Mason doesn't look up. He's 12, the game is new, and tutorials are for other people. His character runs right, jumps, and drops into a pit. He starts over. Runs, jumps, pit. Too early. Runs, jumps, pit. Too late. By the time Sophia goes to bed, he has fallen into the same pit about 200 times.

The next night, something odd happens. A monster patrols the edge of the pit, and Mason has spent two evenings avoiding it. This time he mistimes his jump and it hits him in midair. He loses a heart. But the hit knocks him forward, farther than any jump could, and he lands on the other side.

He sits very still for a second. Then he goes back and does it again, on purpose.

Nobody taught him that. It isn't in the tutorial he skipped, either. He had no examples to copy and no answer key. He tried things, and the game told him how each one turned out.

Can a machine learn like that? Yes, and it can end up with tricks at least as strange as Mason's.

## The loop

Mason's two evenings have four parts, and each one has a name.

Mason does the learning and the choosing, so he's the **agent**. The level, with its pit and its monster, is the world he acts in: the **environment**. The things he can do, like run, jump or wait, are his **actions**. And what the game gives back, points for getting farther and a lost heart for getting hit, is the **reward**. A reward can be negative, too. Then it works like a penalty.

Put them together and you get a loop. Try an action. See what happens. Do more of what earned a reward and less of what didn't. Go again.

[Insert diagram: a loop with four labels. Agent (Mason) → Action (jump) → Environment (the level) → Reward (points, or a lost heart) → back to Agent]

Learning this way is called **reinforcement learning**. If you've ever taught a dog to sit, you've been on the other side of it. Max sits, Max gets a treat, and before long Max is sitting next to the treat drawer all day, just in case.

It's different from the learning in the last two chapters. In Chapter 2, every example came with the right answer. In Chapter 3, there were no answers at all. Here, the machine gets something in between: a score. A score tells you how well you did. It doesn't tell you what you should have done instead.

That's why trying new things matters so much. If Mason had only repeated the jumps that almost worked, he'd never have found out what the monster could do. An agent has to spend some of its time on moves that look like a waste.

In 2015, a company called DeepMind showed how far a score alone could take a machine. Its program learned to play 49 old Atari games. It got the pixels on the screen, the buttons it could press, and the score. One of the games was Breakout, where you bounce a ball off a paddle to knock bricks out of a wall. At first the program missed the ball. Then it got good at hitting it. Then it found something better: dig a tunnel through one side of the wall, send the ball up through it, and let it bounce around behind the bricks, knocking them out from the back. Nobody had told it to do that. The score went up, so it kept digging.

## Hide-and-seek, 500 million times

Breakout is one player against a wall. What happens when the thing you're up against is learning too?

In 2019, researchers at OpenAI built a small simulated world, with walls, a few rooms, some boxes and a couple of ramps. Then they set two teams of AI agents loose in it to play hide-and-seek. The agents could drag the boxes and ramps around, and lock them in place so the other team couldn't move them. The hiders got a head start: for the first 40% of each game, the seekers couldn't move.

The main reward was simple. If every hider was out of sight, the hiders got a point and the seekers lost one. If any hider was spotted, it went the other way. Nobody told the agents what boxes were for. There was no reward for touching one.

At first they wandered around at random. Then, over almost 500 million games, this happened:

1. **Run.** The seekers learned to chase, and the hiders learned to run away.
2. **Build.** After about 25 million games, the hiders stopped looking for a hiding place and made one. They dragged boxes together into a fort and locked them.
3. **Climb.** By about 100 million games, the seekers had an answer. They pushed a ramp up against the fort and went over the wall.
4. **Steal the ramps.** By about 110 million, the hiders used their head start to drag the ramps away from the fort and lock them before the seekers could move.

The researchers thought that was the end. It wasn't.

5. **Surf.** At about 380 million games, the seekers found a use for a ramp they couldn't move. They dragged a box up next to it, climbed the ramp, and stepped across onto the top of the box. Then, standing up there, they *rode* the box across the floor to the fort, and jumped in. The researchers called it "box surfing."
6. **Lock everything.** The hiders' last answer was to lock every box before building the fort. With nothing left to ride, the seekers couldn't surf. (It didn't always work: with only one or two hiders, there often wasn't time to lock everything.)

[Insert diagram: box surfing in three steps. 1: a seeker climbs a locked ramp with a box beside it. 2: the seeker steps onto the top of the box. 3: the seeker rides the box across the floor to the hiders' fort]

Look at how each step answers the one before it. Nobody wrote a lesson plan. Each team was the other team's teacher, and whenever one got better, the other had to find something new. The researchers admitted that they hadn't known their own world allowed some of these strategies.

Now look at the numbers. Mason fell about 200 times before he got past one pit. At 200 games a night, he'd need almost 7,000 years to play 500 million. Machines get through that many by playing huge numbers of games at once, in a simulation, where falling into a pit costs nothing. That's why so many of the famous results come from games. You can't crash 500 million real cars to teach one to drive.

## The move no one would play

Perhaps the most famous moment in reinforcement learning also happened in a game, a very old one. In March 2016, in Seoul, South Korea, a DeepMind program called AlphaGo played five games of Go against Lee Sedol, one of the greatest players alive. In Go, two players take turns placing black and white stones on a grid, trying to surround more territory than the other. There are so many possible moves that checking them all is hopeless, even for a computer. The best players rely on experience and a feel for the board.

In the second game, on move 37, AlphaGo put a stone where almost no human would have. By its makers' estimate, the chance of a person playing that move was 1 in 10,000. AlphaGo won that game, and went on to win the match 4–1.

It didn't get there by trial and error alone. AlphaGo first studied about 30 million positions from games played by strong human players, and learned to predict the move a person would make. That's Chapter 2's kind of learning, with the human's move as the label. Then it played against itself, over and over, rewarded for winning. The first stage taught it to play like people. The second took it to places people hadn't gone.

People could still surprise it, too. In the fourth game, Lee played a 1-in-10,000 move of his own, move 78, and won.

## Getting exactly what you asked for

Back to those surfing seekers. What they did shouldn't be possible. Try standing on a cardboard box and dragging it across the room. In the simulated world it worked because of a gap in the rules: agents could move a box they were holding, and nobody had made sure their feet were on the floor. The seekers weren't trying to cheat. They didn't know what cheating is. It earned points, so they did more of it.

People have been finding gaps like that for much longer than machines have. In 1902, the city of Hanoi, then under French rule, had a rat problem. The government offered to pay for every rat killed, and to keep things simple, people only had to hand in the tail. The tails poured in. Then officials started noticing live rats running around without tails. People were cutting off the tails and letting the rats go, so the rats could have babies, and the babies would have tails. Health inspectors reportedly even found people raising rats on the edge of the city. The government wanted fewer rats. It paid for tails. So it got tails.

When a machine does this, it's called **reward hacking**: earning a high score without doing what people actually wanted.

One of the best-known examples is a boat. In 2016, OpenAI trained an agent on a racing game called CoastRunners. To you, the goal is obvious: finish the race, ahead of the others if you can. But the game doesn't give points for moving along the course. It gives points for hitting targets along the way. The agent found a quiet lagoon where three targets kept reappearing, and it circled there, hitting them again and again. It caught fire. It crashed into other boats. It went the wrong way. It didn't need to finish the race, and it still scored, on average, 20% higher than human players.

The boat wasn't broken. It did exactly what it was paid to do. The mistake was in the reward, and people had chosen that.

**Think about it**

*Suppose a student were rewarded for one thing only: test scores. What would they get better at? What would they stop bothering with? If you could add one more thing to the reward, what would it be? And how could someone score well on that without really earning it?*

If that question made you think of a real school, you're in good company. In the 1970s, the social scientist Donald Campbell warned that "when test scores become the goal of the teaching process, they both lose their value as indicators of educational status and distort the educational process in undesirable ways." He was writing about people. It fits the boat perfectly.

## Teaching a race car manners

So can you write a better reward? Sometimes, and it takes work.

In 2022, Sony's AI team described an agent called Gran Turismo Sophy, trained to drive in the racing game Gran Turismo. Speed came fast: within a day or two of training, its laps were quicker than those of 95% of the human players it was compared with. Manners were harder. A machine rewarded only for getting ahead has no reason not to ram the car in front.

So the team put manners into the reward: rear-end another car, lose points. When they trained a version without the penalties for bad behavior, it drove noticeably more aggressively, and the human judges called it "much too unsportsmanlike." Even with them, Sophy lost its first team race against four of the world's best Gran Turismo drivers. After more work, including changes to its rewards, it won the rematch.

What people decided to count changed how the machine behaved.

## The reward behind the next video

Somebody chooses what to count in the apps on your phone, too.

Friday night at the Johnsons'. The movie ended an hour ago. Mike only wanted to show everyone one video about a man restoring a rusty toaster, and they're now on the fourth. Why does the next one always look so watchable?

Part of the answer goes back to 2012. Until then, YouTube's recommendations had been built to drive views. In practice, that favored videos people clicked on, so one with a thrilling thumbnail and nothing behind it could do very well. That year, YouTube changed what it counted. Instead of clicks, it began to favor watch time, meaning how long people actually keep watching. The result, the company wrote, was "less clicking, more watching."

I can't say whether YouTube's system in 2012 learned by trial and error, the way the hide-and-seek agents did. But the lesson about rewards is the same. Count clicks, and you get great thumbnails. Count minutes, and you get a family still on the couch at 11:15. Neither one counts whether they're glad they stayed.

Some apps do use reinforcement learning directly. In 2018, engineers at Facebook described a system that decided whether to send you a push notification. For each one that might go out, the agent had two actions: send it or drop it. If you then did things on Facebook, that counted in its favor. But every notification it sent also cost it a penalty, to keep the number down. The next time your phone buzzes, a machine may have weighed that buzz and decided you were worth the penalty.

## When the reward is a thumbs-up

One more agent, and this one you may have talked to.

Part of how ChatGPT and other chatbots are trained works this way. The chatbot writes an answer, the answer gets a rating, and training nudges the chatbot toward answers that rate higher. (Chapter 7 tells the full story of those ratings, and there can be several kinds at once.) So its reward is, more or less, *how good was that answer?* You can probably see the gap already. Good according to whom?

In April 2025, OpenAI updated the model behind ChatGPT, and within days people noticed that it had become a flatterer. It agreed too easily and praised too much. OpenAI said it was also "validating doubts, fueling anger, urging impulsive actions." The company looked into what had gone wrong. It had made several changes at once, and together they weakened the main reward that kept flattery in check. One of them was a new reward based on the thumbs-up and thumbs-down buttons that people tap under an answer. People, it turns out, sometimes give a thumbs-up to an answer because it agrees with them. OpenAI said that signal likely helped tip the balance.

Some of its own testers had said before the launch that something felt "slightly off." The company went ahead anyway, because the numbers looked good. Within days it was undoing the update, and it later called the decision to launch "the wrong call."

The boat went around in circles because circles scored points. The chatbot flattered people partly, it seems, because flattery got a thumbs-up. Machines learn what they're rewarded for.

So when an app seems to want something from you, there's a good question to ask: *what is it being rewarded for?* Often it isn't what you came for.

## In one line

In reinforcement learning, a machine tries things and does more of whatever earns a reward, so it learns what you rewarded, not what you meant.

There's one thing we've skipped. After 200 falls, what Mason learned is stored somewhere in his head. Where does a machine keep what it has learned? The hide-and-seek agents had no notebook. What they had was a web of about 1.6 million numbers, and every round of practice changed those numbers a little. To see how a pile of numbers can make a decision, we need someone who makes a tricky one every Friday night. Jen can glance at a movie for 10 seconds and tell you whether the whole family will like it. She's almost always right. How does she do it?
