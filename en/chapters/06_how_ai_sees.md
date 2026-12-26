Chapter 6

# How AI Sees

![A kitchen table with two phones and two printed photos lying face down. One photo is marked “Sophia (for science),” and the phone beside it shows a closed lock. The other is marked “Dad, at the lake,” and the phone beside it shows an open one.](images/06-opener.png)

"It's for science," says Mason.

He's already tried his own face on Sophia's iPhone. Nothing. Now he's back with her yearbook photo, printed full size. He holds it in front of the phone and keeps very still. The little lock on the screen shakes: no.

"Told you," says Sophia.

So Mason turns to his dad's phone, an Android, lying next to the toast. He prints a picture of Mike, the one from the lake, and holds it up. The phone opens.

Nobody says anything for a second.

"That's my phone," says Mike.

The Johnsons are invented, but the trick isn't. A British consumer group called Which? (the question mark is part of the name) has tried it on 208 phones since 2022, holding a printed photo of a face up to each one. It worked on 133 of them.

So there are two puzzles on the kitchen table. How does a phone know a face at all? And why did one phone fall for a piece of paper when the other didn't? Both answers come from **computer vision**, the work of teaching machines to make sense of pictures.

## A picture is a pile of numbers

You look at the photo from the lake and see Mike squinting into the sun. The phone sees numbers.

A digital photo is made of tiny colored squares called **pixels**. Each one is stored as three numbers: how much red, how much green, how much blue, usually on a scale from 0 to 255. A pixel from Mike's sunburned nose might be 227, 140, 120. A 12-megapixel photo has about 12 million pixels, so to a computer it's a list of about 36 million numbers.

![A close crop of Mike's nose and cheek, divided into small colored squares. One square from his sunburned nose is enlarged, with its three numbers: red 227, green 140, blue 120.](images/06-pixels.png)

You already have a hint about Mason's trick. Point a camera at Mike, and you get a list of numbers. Point it at a good photo of Mike, and you get a very similar list. It doesn't come with a note saying "this one is paper."

But first, the harder question. How do you get from 36 million numbers to "that's a face"?

You could try writing rules. An eye is a dark circle inside a white shape. Unless it's closed. Or behind glasses, or in shadow, or seen from the side. It's the problem from Chapter 1 again: the list never ends. Researchers tried for decades to describe the visual world by hand, and for something as messy as a dog, it never worked very well.

So they let the machine work out what to look for.

## A node that slides

The first step uses something you've already met: the node from Chapter 5. It takes numbers in, multiplies each by a weight, and adds them up. Jen's node looked at three clues about a movie. This one looks at a tiny patch of a picture, three pixels wide and three pixels tall.

To keep the arithmetic small, forget color and give each pixel one made-up number for brightness, from 0 for black to 9 for white. Now give the node these weights: the left column of the patch counts as plus 1, the middle column as 0, and the right column as minus 1. Here's what it says about two patches of Mike's photo:

| Patch | Left column × 1 | Middle column × 0 | Right column × −1 | Total |
|---|---|---|---|---|
| The middle of his cheek (all 8s) | 8 + 8 + 8 = 24 | 0 | −(8 + 8 + 8) = −24 | **0** |
| Where his cheek (8s) ends and the dark trees (1s) begin | 8 + 8 + 8 = 24 | 0 | −(1 + 1 + 1) = −3 | **21** |

On the smooth cheek, the two sides cancel out. Where bright skin meets dark trees, the total jumps. Those nine weights have found the edge of a face, and all they did was multiply and add.

Now slide the same nine weights across the whole photo, one step at a time, left to right and top to bottom. Wherever the total is big, there's an edge with light on the left and dark on the right. A small set of weights that slides over a picture like this is called a **filter**. And because it slides, it can find an edge in the corner just as easily as one in the middle.

![A grid of brightness numbers: 8s for Mike's cheek, 1s for the dark trees behind him. A 3-by-3 filter, with plus 1 on the left, 0 in the middle and minus 1 on the right, slides across it. On the cheek the total is 0. Where the cheek meets the trees it's 21.](images/06-filter.png)

One filter finds one kind of thing. Ours would miss the other side of Mike's face, where dark trees meet bright skin, and it takes a second filter, with the plus and minus swapped, to catch that. So a layer has many filters, all sliding over the same picture, each looking for something different.

Every filter leaves behind a grid of totals, a kind of map that says *edge here, nothing there*. The next layer never sees the photo. It slides its own filters over those maps. If the first layer finds edges, the second can find places where two edges meet: a corner. A network built this way is a **convolutional neural network**, or **CNN**. (Convolution is the mathematical name for the sliding.) AlexNet, the photo-contest winner from Chapter 1, was one.

I chose those nine weights to catch an edge. A real CNN has to find its own. Its filters start out random, and training adjusts them, mistake by mistake, the way it fixed our movie node.

## From edges to dogs

What do the filters end up looking for, if nobody tells them?

In 2013, two researchers at New York University, Matthew Zeiler and Rob Fergus, found a way to look. They took a network a lot like AlexNet, trained on 1.3 million labeled photos, and checked what made each layer respond most strongly:

| Layer | What it responded to |
|---|---|
| 1 | Edges and patches of color |
| 2 | Corners, and edges combined with color |
| 3 | Textures, such as mesh, and even text |
| 4 | Parts of things, like a dog's face or a bird's legs |
| 5 | Whole objects, like dogs in different poses |

![Five layers drawn as a staircase. Layer 1: edges and colors. Layer 2: corners. Layer 3: textures. Layer 4: parts, like a dog's face. Layer 5: a whole dog.](images/06-ladder.png)

Edges make corners. Corners make textures and shapes. Shapes make a dog. Each layer only has to build a little on the one before it, and by the fifth, a pile of numbers has turned into something with ears.

The labels were the names of things, like "beagle" or "computer keyboard." They said nothing about edges being useful, or about dogs having faces. The network found those things on its own, because they helped it get the answers right.

Machines that see like this now do all kinds of work, some of it on movie night. An hour of *Stranger Things* has nearly 86,000 frames, and in 2018 Netflix described tools that go through every one, looking for faces, expressions and blur, and hand the best to its human designers. Which picture you then see for a title can depend on you. In Netflix's own example, someone who watches a lot of romances might get *Good Will Hunting* with Matt Damon and Minnie Driver on the front, and someone who watches comedies might get Robin Williams. Same movie, two different promises.

## The rule for a strike

Not every decision made from a picture has to be learned.

Grandpa Bob has watched baseball for 60 years and has shouted at umpires for most of them. Since the 2026 season, major-league players can do something about a bad call. A batter, pitcher or catcher taps his cap or helmet, and about 15 seconds later a computer, fed by cameras around the field, says whether the pitch was really a strike.

It looks like AI at its smartest, but that decision is a rule somebody wrote down. The strike zone is a rectangle over home plate, as wide as the plate, with its top and bottom set by the batter's height. If any part of the ball touches it, it's a strike. The system measures where the ball went and checks the rule, like a thermostat with cameras for eyes.

When you can write down exactly what you're looking for, you don't need learning. When you can't, you do. And nobody has ever written down the rule for a dog, or for Sophia's face.

## Your face, in numbers

Now back to Sophia's iPhone. It has never been trained to recognize *Sophia*. There wasn't time: she set up Face ID in under a minute.

What Apple did train is a network that's good at faces in general. From more than a billion images, the company says, that network learned what makes one face different from another. When it looks at a face, it doesn't answer with a name. It answers with a list of numbers that describes that face. Two looks at the same person should give two lists that are close together. Two different people should give lists that are far apart.

So on the day Sophia set up her phone, it looked at her face and saved the numbers, not the photo. Every time she picks it up, it looks again, makes a fresh list, and compares. Close enough? Open.

"Close enough" is a bar, like the 30 points in Chapter 5, and somebody has to decide where it goes. Accept lists that are only a little alike, and a stranger can get in. Insist on a nearly perfect match, and the phone locks Sophia out every time she gets a haircut. Apple says the chance of a random person opening your phone is less than 1 in a million. But it also says the odds are higher for twins, for brothers and sisters who look like you, and among children under 13. Mason is Sophia's brother, and he's 12. His first try wasn't quite as silly as it looked.

## Why the paper worked

That still leaves the piece of paper.

Mike's phone uses its ordinary selfie camera, which takes a flat picture. A flat picture of Mike and a flat picture of a *picture* of Mike give nearly the same numbers. The phone looked at the numbers, found Mike in them, and opened. It answered the question it was built to ask: does this look like Mike? Nobody had built it to ask the other one: is Mike actually here?

Sophia's phone gets one more clue. When she looks at it, it shines thousands of dots on her face in infrared light, which people can't see. From the way the dots land, it works out how far away each part of her face is: nose close, eyes a little farther back, ears farther still. That's a map of depth. Do the same with a sheet of paper, and the map is flat: Sophia's nose is exactly as far away as her ears. Apple puts it this way: Face ID "always requires depth information, which isn't found in print or 2D digital photographs."

![Two side views with a phone facing them. On the left, Sophia's head in outline: her nose is closest to the phone, her eye a little farther, her ear farther still. On the right, her printed photo, which from the side is just a straight line: eye, ear and nose are all the same distance away.](images/06-depth.png)

It isn't that iPhones see well and Androids don't. Some Android phones measure depth too. And a few get by with a flat camera, because their makers trained them to tell a real face from a fake one. A flat picture can still hold small hints that it's only paper, if somebody teaches the machine to look for them. Nobody had taught Mike's. Samsung's US support page says it plainly: face recognition is "less secure than Pattern, PIN, Iris, or Fingerprint." Mike never read that page. He uses his fingerprint now.

Phones aren't special in this. Any machine can judge only what it's given, and it answers only the question it was built to ask.

## Running it backward

A network can turn a face into numbers. Can one turn numbers into a face?

Yes. And if you change the numbers, you get a different face, including the face of someone who has never existed.

In 2014, Ian Goodfellow and his colleagues published one way to teach a machine to do it. It works like a game between two networks. The first is a forger: it makes fake pictures. The second is a detective: it looks at a mix of real pictures and fakes, and says which are which. When the detective catches a fake, the forger learns to make better ones. When a fake fools the detective, the detective learns to look harder. It's hide-and-seek from Chapter 4 all over again, with each side teaching the other, until the fakes are good enough to fool people.

Many of today's image generators, the kind where you type what you want and get a picture, learn a different way. They start with random static, like an old TV with no signal, and clean it up step by step until a picture appears.

A fake photo, video or voice of a person, made with deep learning, is called a **deepfake**.

So who's winning, the forgers or the detectives? In 2020, Facebook announced the results of a contest to find out. More than 2,000 people entered programs built to spot fake videos. On the videos used for the public scoreboard, the best program was right 82.6% of the time. Then came the real test: 10,000 videos the contestants had never been given. The program that won was right 65.2% of the time.

That's why you ask: *tested on what?* A detector learns the mistakes of the fakes it has seen. The next forger makes different ones. When a website promises to tell you whether a video is real, it may never have seen a fake like that one.

## Seeing isn't believing

In October 2023, people scrolling TikTok saw MrBeast, one of the biggest stars on YouTube, offering 10,000 viewers a new iPhone for $2. He's famous for giving things away, so why not? But it wasn't him. It was a deepfake in a paid ad. TikTok, which checks ads with a mix of people and AI, took it down within a few hours. The real MrBeast asked whether social media companies were ready for this. Just days earlier, Tom Hanks had warned his followers about a video selling a dental plan "with an AI version of me."

A few months later, a deepfake cost somebody a lot more than $2. An employee in the Hong Kong office of Arup, a British engineering company, got a message that seemed to come from the company's chief financial officer, with an invitation to a video meeting about a secret deal. The employee joined, and there was the CFO, along with other people from work. Afterward, about $25 million went out, in 15 payments. Everyone else on that call was fake. Police believe it wasn't even a conversation: the scammers had made a video ahead of time from clips they found online, played it, and then made an excuse and ended the meeting. If they're right, the employee had been in a meeting with a recording.

There's a quieter danger, too. Once anybody can fake a video, anybody caught in a real one can say, "That's fake." A deepfake can make a lie look true. It can also make the truth easier to deny.

## Grandma Linda hangs up

Tuesday, 4:15 p.m. Grandma Linda's phone rings, and it's Mason, crying. There's been an accident. He's in trouble, he needs money right now, and please, please don't tell Mom.

It's his voice. She'd know it anywhere.

The scam is real. The Federal Trade Commission warned about it in 2023: with a short clip of someone's voice, maybe from a video posted online, a scammer can make a copy that says anything. A voice is a pile of numbers, too.

Linda doesn't try to judge the voice. She hangs up and calls Jen, on the number she's had for years.

"Mason?" says Jen. "He's on the couch. He's eating cereal."

The voice was perfect, just as the paper Mike was perfect. Listening harder wouldn't have helped. She needed a clue the fake couldn't supply, the way Sophia's phone doesn't care how good a photo is and checks for depth instead. The FTC gives the same advice: don't trust the voice, and call the person back on a number you know. The FBI suggests one more thing, a secret word that only your family knows. The Johnsons have one now. Mason wanted "exploding train." I can't tell you what they picked.

**Think about it**

*If someone you love called right now, upset and asking for money, how would you check that it was really them? What could you ask that a stranger couldn't find online? And if your family had a secret word, who would need to know it?*

## In one line

A machine learns to see by finding edges in a pile of numbers, then parts, then faces, but it can judge only what it's given, and the same kind of learning can make a face that was never there.

Pictures come as numbers, so a machine has somewhere to start. Words don't. What number is "grandma"? How much red is there in "sorry"? And yet you can type a question to a chatbot and get back a whole paragraph that makes sense. To see how, finish this sentence: "Happy birthday to ___." You didn't have to think about it, did you? The machine doesn't, either.
