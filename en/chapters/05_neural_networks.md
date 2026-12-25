Chapter 5

# Neural Networks

[Insert diagram: the Johnsons on the couch on a Friday night, Jen pointing the remote at a TV with three movie posters on it: a heist, a lighthouse, and an exploding train]

Friday night, 7:50. Three movies are left on the screen, and Mason wants the one with the exploding train.

"No," says Jen.

"You haven't even seen it!"

"I've seen the trailer. That was the movie."

She scrolls back to one about a lighthouse keeper. The trailer is two minutes of fog. Mason groans. But Jen's sister loved it, and so did the neighbor who never likes anything. "This one," says Jen. By 9:30, nobody on the couch has looked at a phone in an hour.

Jen can do this in 10 seconds, and she's almost always right. She doesn't have a formula. What she has is years of Friday nights, some of them terrible, and a feeling for which clues to trust.

You can write that feeling down as numbers. Do that, and you've built the smallest piece of a neural network, the kind of machine behind face unlock, ChatGPT and most of the AI in the news. So let's build one. It takes some multiplying and adding, and I'll do all of it.

## Jen in three numbers

The house rule from Chapter 1 has already shortened the list: PG-13 or under, and it has to end by ten. For the movies that are left, say Jen looks at three clues and gives each one a score from 0 to 10. (The movies and all the scores are made up.)

- **Trailer:** how good does it look?
- **Genre:** is it a kind of movie this family likes?
- **People we trust:** did they like it?

The clues don't count equally. A trailer is an ad, made by the people selling the movie, so Jen barely listens to it. Genre tells her more. The people she trusts tell her the most. So give each clue a number for how much it counts:

- Trailer: 1
- Genre: 2
- People we trust: 3

A number like that is called a **weight**. Multiply each score by its weight, add up the results, and you get a total. Then set a bar, the total a movie has to reach to get a yes. Say it's 30.

| Movie | Trailer ×1 | Genre ×2 | People we trust ×3 | Total | 30 or more? |
|---|---|---|---|---|---|
| The heist comedy | 7 × 1 = 7 | 9 × 2 = 18 | 8 × 3 = 24 | 49 | **Yes** |
| The lighthouse | 2 × 1 = 2 | 6 × 2 = 12 | 9 × 3 = 27 | 41 | **Yes** |
| The exploding train | 10 × 1 = 10 | 5 × 2 = 10 | 2 × 3 = 6 | 26 | **No** |

The train has the best trailer of the three, a perfect 10, and still loses. The lighthouse has the worst, and still wins.

[Insert diagram: a single node. Three arrows come in, labeled Trailer 10, Genre 5, People we trust 2, with weights 1, 2 and 3 on the arrows. Inside the circle: 10 + 10 + 6 = 26. An arrow goes out, labeled "Below 30: No"]

Now move the bar. At 20, the exploding train gets in. At 45, even the lighthouse is out. The bar decides how picky the whole thing is. Engineers get the same effect by adding one more number to every total, called the **bias**. Our bar of 30 is a bias of −30: every movie starts 30 points behind and has to climb back to zero to get a yes. (Bias here has nothing to do with being unfair. That kind of bias gets its own chapter, Chapter 9.)

And that's it. Take some numbers in, multiply each by its weight, add them up, compare the total with a bar, pass the answer on. A thing that does this is called a **node**, or an artificial neuron. There's no magic in it. You could run one on the back of a pizza box.

## Four wrong answers

I picked those weights myself, by watching Jen. In a real network, nobody picks them. The machine has to find them, and it starts out knowing nothing.

What it does have is examples with answers, as in Chapter 2: for each movie, whether the family really ended up liking it.

So let's start our node off badly. Give it the weights backward: trailer 3, genre 2, people we trust 1. This node loves a good trailer. Show it the exploding train:

10 × 3 + 5 × 2 + 2 × 1 = **42**

Well over 30. The node says yes. But the answer attached to this one is no: say the family had watched it, and it was a flop. What should change?

The total was too high, so the weights should come down, but not all by the same amount. The trailer's score was a 10, so it did the most to push the total up, and it should take the most blame. The people Jen trusts had given the movie a 2. They hardly pushed at all. A simple rule does the job: lower each weight by a tenth of that clue's score. The trailer drops by 1, genre by 0.5, people we trust by only 0.2.

When the node makes the opposite mistake and says no to a movie the family would have loved, flip the rule. *Raise* each weight by a tenth of its score.

Now go back and forth between the train and the lighthouse, fixing the weights after each mistake. Each row shows the weights after the fix:

| Movie | Total | The node says | Trailer weight | Genre weight | People we trust weight |
|---|---|---|---|---|---|
| *Start* | | | 3 | 2 | 1 |
| The exploding train | 42 | Yes. Wrong. | 2.0 | 1.5 | 0.8 |
| The lighthouse | 20.2 | No. Wrong. | 2.2 | 2.1 | 1.7 |
| The exploding train | 35.9 | Yes. Wrong. | 1.2 | 1.6 | 1.5 |
| The lighthouse | 25.5 | No. Wrong. | 1.4 | 2.2 | 2.4 |

Four mistakes, four small corrections. Now try all three movies again. The heist gets 48.8: yes. The lighthouse gets 37.6: yes. The train gets 29.8: no, just barely. All three are right. (Tested on what, you should be asking by now. Two of them are the movies it practiced on. Only the heist was new, and one movie isn't much of a test.)

Look at the last row of the table. People we trust counts the most, then genre, then the trailer. That's Jen's order. Nobody told the node that trailers lie. It worked that out from two movies and four mistakes.

In Chapter 2, I said that when a model gets something wrong, it "adjusts its insides a tiny bit." These are the insides. (I made the corrections big so you could see them. A real network changes its weights by much less each time, over far more examples, and it adjusts the bias too.)

**Think about it**

*Pick something you can judge in seconds: whether a restaurant will be good, whether a friend is upset, whether a used car is a bad idea. Which clues do you use? Which one counts the most? And which one fooled you until you learned to trust it less?*

## The machine that was going to be conscious

An invention built from parts like these made the news in 1958. The US Navy had paid for the work of a psychologist named Frank Rosenblatt, who called it the **Perceptron**. For the demonstration, it ran on a computer the size of a room. It looked at one punch card after another, the stiff paper cards that computers read back then, each marked on the left or on the right. After about 50 tries, it could tell which was which.

Left from right. That was the achievement, and in 1958 it was a real one, because nobody had given the machine a rule. Here's how a story in *The New York Times* put it: "The Navy revealed the embryo of an electronic computer today that it expects will be able to walk, talk, see, write, reproduce itself and be conscious of its existence."

It wasn't the last time someone looked at a small success in AI and saw a mind on the way.

The Perceptron had only one layer of nodes that learned, and there are things a single layer just can't do. Here's one. Suppose the Johnsons like only two kinds of movies: scary ones and musicals. But they tried a scary musical once, and never again. Split "genre" into two simpler clues, *is it scary?* and *is it a musical?*, and the right answers look like this:

| Movie | Scary? | Musical? | Watch it? |
|---|---|---|---|
| An ordinary movie | no | no | **No** |
| A scary movie | yes | no | **Yes** |
| A musical | no | yes | **Yes** |
| A scary musical | yes | yes | **No** |

Can one node learn that? "Scary" has to add enough points to lift a movie over the bar. So does "musical." But then a scary musical collects both sets of points, gets the highest total of all, and sails over the bar too.

What about a minus sign? A weight can be negative, so that a clue takes points away. But then a scary movie would score *lower* than an ordinary one, and the ordinary one is already a no. You can change the weights all night. One node will never get all four right.

The way out is to use more than one.

## Nodes that feed nodes

Start with two nodes, both looking at the same two clues. The first has a low bar: it says yes if a movie is scary, or a musical, or both. The second has a high bar: one clue isn't enough, so it says yes only when a movie is both.

Neither one makes the final call. They pass their answers on to a third node, which treats those answers as *its* clues. A yes from the first node adds points. A yes from the second takes away even more. So a scary movie passes. A musical passes. A scary musical gets the points and then loses them, and it's a no. All four right.

That's a **neural network**: nodes feeding other nodes, in layers. The clues come in at the **input layer**. The answer comes out at the **output layer**. The ones in between are called **hidden layers**, because you don't see them from the outside: clues go in, an answer comes out, and their numbers stay in the middle. (In most real networks, a node doesn't pass on a plain yes or no. It passes on a number that says how strong the yes is.)

[Insert diagram: a small network. Input layer: two clues, "Scary?" and "Musical?". Hidden layer: two nodes, "Either one?" and "Both?". Output layer: one node, "Watch it?". Every node in one layer is connected to every node in the next. The arrow from "Either one?" to the output has a plus sign, and the arrow from "Both?" has a bigger minus sign]

I gave those hidden nodes tidy jobs so you could follow along. In a real network, nobody hands out the jobs. The hidden nodes start with random weights and end up looking for whatever helps the answer come out right. Sometimes a person can work out what one of them is looking for. Often, like some of the movie sliders in Chapter 3, it doesn't match anything we have a word for.

## Who's to blame for a missed free throw?

Layers fix one problem and create another. With one node, blame was easy: the trailer's score was right there. But when a big network gets something wrong, the mistake shows up only at the very end. Which of the millions of weights behind it should change?

A basketball coach solves this problem every day. A free throw falls short and to the left. The coach can't fix the ball. So she works backward. The ball went left because the hand was turned at the release. The hand was turned because the elbow was sticking out. And it fell short because the knees never bent. One miss, traced back step by step, and each part of the body gets its own note. Elbow, tuck in a lot. Knees, bend a little more. Feet, you're fine.

A neural network learns the same way. It measures how wrong the answer was, then sends that error backward, from the output layer through the hidden layers, working out how much each weight added to the mistake. Then every weight gets its own small correction. The method is called **backpropagation**, or backprop for short: passing the error back.

The idea has more than one inventor, but it caught on after a 1986 paper showed that with backprop, hidden nodes could find useful jobs on their own. That was what the Perceptron had been missing: a way to train more than one layer. (One of the paper's authors, Geoffrey Hinton, shared the 2024 Nobel Prize in Physics for his work on neural networks.)

## What "deep" means

By the late 1990s, neural networks were doing real work: a system built around them was reading the amounts on millions of checks for American banks. But for harder jobs, like recognizing whatever happens to be in a photo, networks needed to be bigger, with more layers. A network with many hidden layers is called deep, and that's all the "deep" in **deep learning** means. It doesn't mean the machine is having deep thoughts.

Why do extra layers help? Each one can build on what the last one found. In a photo, early layers pick up simple things like edges, and later ones combine them into something more like an ear or a wheel. (Chapter 6 shows this happening.) But more layers mean more weights, and more weights need more examples and much more arithmetic. For years there wasn't enough of either.

The examples came from the internet. The arithmetic came from video games like Mason's. To draw a game, a computer has to do a huge number of small, simple calculations at the same time, so companies built special chips for it, called **GPUs**. A neural network also needs a huge number of small, simple calculations at the same time. You've seen them: multiply, add, repeat.

That's why AlexNet, from Chapter 1, ran on two video-game graphics cards. It had eight layers that learned, and when its makers tried taking out any one of the middle ones, it did worse. Depth mattered.

## Counting to 175 billion

All the weights and biases in a network together are called its **parameters**. Everything the network has learned is in them. That's the answer to the question at the end of the last chapter: a machine keeps what it knows in its numbers.

Our movie node has four: three weights and a bias. Here's how some bigger networks compare. The last column shows how long you'd need to count the parameters out loud, one every second, without stopping to sleep:

| Network | Parameters | Time to count them |
|---|---|---|
| Our movie node | 4 | 4 seconds |
| The hide-and-seek agents (Chapter 4) | 1.6 million | about 18 and a half days |
| AlexNet, 2012 | 60 million | almost 2 years |
| GPT-3, 2020 | 175 billion | about 5,500 years |
| Llama 3.1 405B, from Meta, 2024 | 405 billion | about 12,800 years |

If you finished counting GPT-3 today, you must have started before the pyramids were built. And training doesn't correct each of those numbers just once. It does it again and again.

You may have heard that these networks "work like a brain." The idea did start there. A brain cell, or neuron, collects signals from other neurons, and if enough of them arrive, it fires off a signal of its own. That's why a node is also called an artificial neuron. But the two are only loosely alike. Your brain has about 86 billion neurons, and each one is a living cell, and many are connected to thousands of others. A node is a bit of multiplying and adding. GPT-3 has more parameters than you have neurons, but that doesn't make it a bigger brain. The two numbers aren't counting the same kind of thing.

## Ask it why

Ask Jen why she said no to the train, and she'll tell you: great trailer, but nobody she trusts liked it. With our tiny node, you can see the reason in the weights. With 175 billion of them, you can't. No single number says "couch means dog" or "trailers lie." What the network knows is spread across huge numbers of them at once, and even the people who built it can't simply open it up and read the reason.

When the decision is a movie, who cares? When it's a loan or a diagnosis, people care a lot. We'll get there in Chapters 8 and 9.

**Try it**

*Google has a free game called Quick, Draw! (quickdraw.withgoogle.com). It gives you something to draw and less than 20 seconds to do it, while a neural network guesses out loud what it is. Watch what it says when you've drawn only two lines. When it gets one wrong, which clue do you think fooled it? One thing to know first: your doodles can join a public collection used for research. You'd be making training data again, but this time they tell you.*

## In one line

A neural network is layers of small calculations, and it learns by tracing each mistake backward and correcting its numbers a little at a time.

So far, we've handed our network neat scores from 0 to 10. The world doesn't come that way. Mason has just printed out Sophia's yearbook photo, and he has a theory. He holds it up in front of her iPhone. Nothing. Then he tries Mike's Android phone, with a picture of Mike, and it opens. Two phones, two flat faces on paper. What did one of them see that the other one didn't?
