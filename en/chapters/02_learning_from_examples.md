Chapter 2

# Learning from Examples

![A phone's photo search for “dog.” Eight of the nine results are Max: standing, asleep, from behind, blurred in the snow. The one in the middle is a brown, fuzzy bath mat.](images/02-opener.png)

At some point, a website has asked you to prove you're not a robot. *Select all squares with traffic lights.* You tapped the squares, hesitated over one that showed just the edge of a pole, tapped it anyway, and moved on with your day.

Here's the part almost nobody noticed. For years, Google's own page for reCAPTCHA, the most familiar of those puzzles, said that solving them helps "digitize text, annotate images, and build machine learning datasets." When you picked out the traffic lights, you were helping show a machine what a traffic light looks like. You've been training AI, for free. You just weren't told it was a job.

Keep that in mind, because it answers the question Chapter 1 ended on. When Sophia searches her camera roll for "dog," up comes Max, plus a fuzzy bath mat. Apple's Photos app has been recognizing what's in pictures, right on the phone, since 2016, and Sophia never labeled a single photo. So who taught it?

Not Sophia. But somebody, somewhere, showed a machine an enormous pile of photos, along with words for what was in them. That's how a toddler learns what a dog is, too. Nobody gives a two-year-old a rule like "four legs, fur, a tail, barks." A parent points and says, "Look, a dog." Then another dog, another day: "Dog." Eventually the child points at a dog they've never seen before and says "Dog!" before anyone else does.

Lots of examples, each with the right answer attached. That's the basic idea behind Sophia's phone, and behind much of the AI you use today. It's called **supervised learning**: someone supervises, the way a teacher does, by supplying the answer for every example. Face unlock, the spam filter in your email, the app that reads a check when you photograph it: underneath, many of them use the same trick.

## Examples with answers

Here's what the examples for a dog finder might look like, each with its right answer:

| Photo | Label |
|---|---|
| Max asleep on the couch | dog |
| Max in the snow, mostly a blur | dog |
| The neighbor's cat in a pumpkin costume | not dog |
| Sophia's old stuffed puppy | ? |
| A T-shirt with a dog printed on it | ? |

The examples a machine learns from are called **training data**, and the right answer attached to each one is its **label**.

The first three are easy. The last two aren't. Is a stuffed puppy a dog? Is a T-shirt? There's no single right answer, so someone has to pick one. Whatever they pick, the machine learns. Remember that; it comes back later in the chapter.

So how does the learning happen? At the start, the machine knows nothing, and its answers are basically random. It looks at a photo, makes a prediction, then checks the label. When it's wrong, it adjusts its insides a tiny bit, so the same mistake becomes a little less likely next time. Then the next photo, and the next, millions of times. (We'll look at what those "insides" are in Chapter 5.) When the training is done, what's left is something that can look at a new photo and say "dog." That's called a **model**. In this book, whenever you see "model," think: an AI that has learned one particular job.

And the bath mat? Somewhere in all those examples, the model picked up that dogs are often brown, fuzzy and lying on a floor. The bath mat is all three. A model's mistakes are a window into what it actually learned.

## Who makes the labels?

The dog finder on Sophia's phone learned from far more than five photos. It takes a huge number of labeled examples to teach a model something as slippery as "dog." A big collection of examples gathered for training is called a **dataset**. So who sits there typing "dog," "cat," "traffic light," millions of times?

People. Sometimes it's you: those traffic lights you tapped were labels. So is the thumbs-down that Mason, Sophia's 12-year-old brother, gives a movie on Friday night: *this family, this movie, no thanks*. The streaming service collects those taps and learns from them.

But big datasets need far more labels than any family hands out. Remember AlexNet from Chapter 1, the program that won the photo contest in 2012? The contest used part of a dataset called ImageNet: millions of photos in all, each labeled with what's in it. The researcher who led ImageNet, Fei-Fei Li, later described how it was built. The work went through an Amazon website that pays people a little for each quick online task. There, "almost 50,000 workers from 167 countries" helped clean, sort and label the images. The breakthrough in Chapter 1 rested on all those clicks.

Labels aren't only for photos, and the work isn't always pleasant. In 2023, *TIME* magazine reported that OpenAI, the company behind ChatGPT, had sent "tens of thousands of snippets of text" to an outsourcing company called Sama in Kenya. Workers there read and labeled descriptions of violence and abuse, so that a safety filter could learn to recognize that kind of content and keep it away from people using ChatGPT. Someone had to read it so that you wouldn't have to.

Sometimes the labelers are volunteers. Point the iNaturalist app at a plant or a beetle, and it suggests what species it might be. Its model learned from photos posted by the app's community: people who love birds, mushrooms and bugs, and who check each other's answers for free.

And sometimes the labels are grades. Remember the Texas tests from the Introduction? The computer system that scores students' written answers learned from responses that people had already graded. Those grades were its labels.

Every one of those labels was a small decision made by a person. Is the stuffed puppy a dog? Is this passage violent? What does a 3-out-of-5 answer look like? People answered those questions, and the model learned their answers, mistakes included.

## Memorizing isn't learning

Before her learner's permit test, one of Sophia's friends found a practice app with a few hundred questions and memorized every answer, word for word. She got a perfect score on every practice round. Then the real test asked the same things in different words, and she was lost. She knew the answers to the practice questions. She didn't know the rules of the road.

Models do this too. A model that memorizes its training data instead of learning the general idea is **overfitting**. On examples it has already seen, it's nearly perfect. Show it something new, and it stumbles.

Picture it with Max. Say every photo of Max that the model saw was taken on the living-room couch, because that's where he always is. The model might learn the wrong lesson: *couch means dog*. It would score perfectly on those photos. Then show it Max in the backyard, and it says "not dog." Show it the empty couch, and it says "dog." It never learned what a dog looks like. It learned a coincidence in the photos.

![What the model learned: couch means dog. Max asleep on the couch: it says “dog,” which is right. Max in the backyard: it says “not dog,” which is wrong. The empty couch: it says “dog,” which is wrong.](images/02-overfit.png)

Researchers at the University of Washington built exactly this kind of trap on purpose. In 2016, they trained a model to tell huskies from wolves, using only 20 photos chosen so that every wolf had snow behind it. The model ignored the animals and learned to look for snow: snow means wolf. The point of the experiment wasn't the model. It was the people. The researchers wanted to know whether humans would notice the cheat. They showed 27 graduate students, all of whom had studied machine learning, how the model did on 10 photos, and 10 of the students trusted it. Then they showed which parts of each photo the model was looking at. After that, only three did.

In 2018, the same kind of trap turned up by accident, with real patients. A team at the Mount Sinai medical school in New York tested AI models built to spot pneumonia in chest X-rays from several hospitals. An X-ray carries clues about where it was taken. One is a metal marker that technicians place in the corner of the image, and it can differ from one hospital to the next. When the team trained a model just to name the hospital, it was right more than 99.9% of the time for two of the three hospital systems.

Why does that matter? Pneumonia was far more common at one hospital than at the others. So a pneumonia model could score well by recognizing the hospital, without really looking at the lungs. And when the team tried their pneumonia models on X-rays from a hospital they hadn't learned from, they did worse in three out of five comparisons.

## The test it hasn't seen

So how do you tell learning from memorizing? You already know the answer. It's the same reason the real permit test doesn't use the practice app's exact questions.

Before training starts, the people building a model split their data in two. Say they have 1,000 labeled photos (made-up numbers, but this is how it's done):

| Part | Photos | What it's for |
|---|---|---|
| Training set | 800 | The model learns from these |
| Test set | 200 | Locked away; the model never sees them while learning |

The model sees the test set only after training is done, like a student facing questions for the first time. Right on 99% of the training photos but only 60% of the test photos? It memorized. Right on 97% of both? It learned something real.

But the test only works if it looks like the world the model will face. Even experts have gotten this wrong. MNIST, one of the most famous datasets in AI, is a collection of handwritten digits, 0 through 9. Some came from high-school students, whose handwriting was messy. The rest came from employees of the US Census Bureau, whose handwriting was much neater. The government agency that put the digits together had set up the employees' digits for training and the students' for testing. Train on tidy digits and test on messy ones, and the score tells you more about the two groups of writers than about how well the model reads. So the researchers who built MNIST in the 1990s mixed the two, about half and half, for both training and testing.

That first setup would have made models look worse than they were. The huskies show the opposite risk: a test that makes a model look better than it is. If the wolves in the test set also stood in snow, the model would pass easily, and nobody would find out it was cheating. A good test set is as varied as real life: bright and dark, blurry and sharp, the expected and the odd.

So the next time someone says their AI is "99% accurate," ask: *tested on what?* If the answer is the training data, the number means almost nothing. If it's a test set, ask the next question: *who and what was in it?*

## Whose photos?

The MNIST story is about more than testing. Train a model only on neat handwriting, and it struggles with messy writing. It can only know the world its examples show it.

Back to ImageNet, the dataset behind the 2012 breakthrough. In 2017, researchers at Google looked at where its photos came from. Of the photos whose location they could work out, about 45% were from the United States. India accounted for 2.1% and China for 1%, even though those two countries are home to more than a third of the world's people. Models trained on data like that, the researchers found, did worse on some kinds of pictures from places that were barely in it, such as photos of grooms.

In 2019, researchers at Facebook tested six image-recognition systems, five of them commercial services, on ordinary household objects, like soap, toothbrushes and spices, photographed in homes around the world. The systems were about 10% less accurate on items from homes earning less than $50 a month than on items from homes earning more than $3,500 a month. Dish soap doesn't look the same everywhere. Neither does the place where people keep their toothbrush.

If you live in the United States, this often works in your favor. Your kitchen, your street and your dog look a lot like the training data, because so much of it came from places like yours. That's probably part of why Sophia's camera roll finds Max. For people whose homes, food and faces were barely in the data, in the US or anywhere else, the very same app works worse. (Voice assistants have the same problem with some accents and ways of speaking, and that story gets its own spot in Chapter 9.)

**Think about it**

*Say you wanted a model to sort your own camera roll into "school," "friends" and "everything else." What would you have to label? Which photos would be hard to decide? And would anyone in your house label them differently than you?*

## In one line

Supervised learning means learning from examples that come with the right answers, and a model can only be as good as its examples and the labels on them.

But most of the world's data doesn't come with answers. Nobody stamps every swipe of a credit card "normal" or "fraud" as it happens. On a summer road trip to Grandma's, Sophia's mom, Jen, gets a text: *Did you attempt a $489.99 purchase in Phoenix?* She didn't. Nobody ever told her bank what her normal spending looks like. So how did it know this purchase wasn't normal?
