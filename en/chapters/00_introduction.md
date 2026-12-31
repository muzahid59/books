# Introduction

![Max the dog lies on a rug at the front door with his head down, as if he'd been asleep. Now one ear has lifted, his eye is open and his tail is wagging. Through the window, a yellow school bus is just pulling up, and the hiss of its brakes travels toward him in blue waves. Nobody is at the door yet, but a yellow thought bubble shows who Max expects: Sophia, smiling as she walks home with her ponytail swinging, in a white shirt and a blue pleated skirt, one hand on the strap of her red backpack.](images/00-opener.png)

*How AI Makes Decisions*

Every school day, at about 3:40, the Johnsons' dog is already at the front door. Max lies with his nose against the glass and his tail sweeping the floor. Sophia isn't home yet. The bus hasn't even stopped.

Nobody taught him this. For two years, on a few hundred afternoons, the bus brakes have let out a long hiss at the corner, and a minute later Sophia has walked in. Somewhere along the way, Max stopped waiting to see her. Now the hiss is enough.

Then one day a delivery truck stops at the corner. Same hiss. Max is at the door in two seconds, tail going. The truck drives away. Nobody comes in.

A week later, a friend's mom drives Sophia home at 5:15. No bus, no hiss. Sophia opens the door, and Max is asleep on the couch. He wasn't expecting her.

This whole book is hiding in that dog. The few hundred afternoons are **data**. "Hiss, then Sophia" is a **pattern**. Running to the door before anyone is there is a **prediction**. And the delivery truck and the ride home? Those are **mistakes**, of two different kinds. The first is a false alarm. The second is a miss, on a kind of day his data never included. You'll meet both kinds again and again.

Notice what Max never does: he never asks *why* the hiss means Sophia. He doesn't know what a school bus is. He doesn't need to. The pattern works anyway, right up until the day it doesn't.

Now imagine a machine version of Max. Instead of a few hundred afternoons with one family, it learns from millions of examples, and it never gets bored. Machines like that are what most people mean today by **artificial intelligence**, or **AI**.

You probably have one in your pocket. Start typing a text, and your keyboard predicts the next word before you get there. Hold your phone up, and it recognizes your face and unlocks. Finish a YouTube video, and the next one is already lined up. Nobody wrote a rule for every word, every face and every video. The machine learned, from huge piles of examples, the way Max learned the hiss.

## The part that isn't cute

Max decides when to run to the door. Computers now help decide much bigger things, and some of those decisions are about you. Some of these systems learned from examples, the way he did. Others mostly check you against a list that people wrote.

Apply for a loan through Upstart, an American company that matches borrowers with banks, and if you get the money, chances are no one at the company ever stepped in. Upstart says 91% of its loans in 2025 were fully automated, which it describes as "no human intervention by Upstart."

Apply for a job, and software may read your résumé before any person does. In a 2021 Harvard Business School study, 88% of employers agreed that qualified candidates for high-skill jobs get "vetted out" of hiring because they don't match the exact criteria in a job description. Most of the software that screens résumés, the study said, can drop anyone who misses certain criteria, whatever else they can do.

Take a state test in Texas, or have a kid who does, and a computer gives the written answers their first score, including in reading. It has since late 2023, and people check only some of those answers. (The state says its scoring system isn't AI, though it was built from answers that people had already scored.) School districts asked for 2,758 reading scores to be rechecked in spring 2024, and 64,489 in spring 2026, even though a district pays $50 for every recheck that doesn't change the score. That's a lot of second looks.

When Max gets it wrong, nobody minds. He gets a pat and goes back to the couch. When a machine gets it wrong, someone might lose a loan, a job interview or a grade, and it can be hard to find out why. You can't ask a dog to explain himself. Often, you can't ask the machine either.

This book is about getting to know that machine: how it learns, what it notices, where it slips, and who pays when it does.

## You don't need to be good at math

You understood Max without any math or code. That's all this book asks of you: first the story, then the name for it. If you forget what a word means, the glossary at the back explains it.

**One promise before we start.** The Johnsons are made up, and so are their relatives and, yes, Max. So are a few numbers I use to make an idea clear, and I'll say so when I do. Everything else is real: the machines, the companies, the studies, the people, and every number about them. Where a machine or a company got something wrong, I haven't hidden it. I give names and dates so you can look things up yourself, and the References section at the end lists where every fact came from. If you finish this book with one new habit, I hope it's that one: checking.

## What's inside

First, how machines learn: from examples with the right answers, by finding groups on their own, and by trial and error. One team of AI players learning hide-and-seek that way found tricks their own researchers didn't know were possible. Then the machine's eyes and voice, including why the same question costs a chatbot more work in Tagalog than in English. Then the decisions machines make about your life, and whether they're fair. Last, the question flips: what does the machine know about *you*?

## Before we begin

**Think about it**

*Who knows what you want before you say it: a pet, a parent, a friend, the person who makes your coffee? Which apps on your phone do the same thing? And who gets it wrong more often, the people or the apps?*

When the Johnsons' TV gets it wrong on Friday movie night, offering a cartoon nobody has watched in years, they just keep scrolling. Most machine mistakes are like that: small, a little funny, easy to ignore. Some aren't.

So let's start with a puzzle. Max couldn't predict the afternoon Sophia came home by car, because he'd never seen an afternoon like it. Yet the Johnsons' phone can predict how long the drive to school will take, on a morning it has never seen before. How?
