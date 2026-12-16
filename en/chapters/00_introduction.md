# Introduction

[Insert diagram: Biscuit the dog at the front door, tail wagging, as a school bus stops outside the window]

*How AI Makes Decisions*

Every school day, at about 3:40, the Johnsons' dog is already at the front door. Biscuit sits with his nose against the glass and his tail sweeping the floor. Sophia isn't home yet. The bus hasn't even stopped.

Nobody taught him this. For two years, on a few hundred afternoons, the bus brakes have let out a long hiss at the corner, and a minute later Sophia has walked in. Somewhere along the way, Biscuit stopped waiting to see her. Now the hiss is enough.

Then one day a delivery truck stops at the corner. Same hiss. Biscuit is at the door in two seconds, tail going. The truck drives away. Nobody comes in.

A week later, a friend's mom drives Sophia home at 5:15. No bus, no hiss. Sophia opens the door, and Biscuit is asleep on the couch. He wasn't expecting her.

This whole book is hiding in that dog. The few hundred afternoons are **data**. "Hiss, then Sophia" is a **pattern**. Running to the door before anyone is there is a **prediction**. And the delivery truck and the ride home? Those are **mistakes**, of two different kinds. The first is a false alarm. The second is a kind of day his data never included. You'll meet both kinds again and again.

Notice what Biscuit never does: he never asks *why* the hiss means Sophia. He doesn't know what a school bus is. He doesn't need to. The pattern works anyway, right up until the day it doesn't.

Now imagine a machine version of Biscuit. Instead of a few hundred afternoons with one family, it learns from millions of examples, and it never gets bored. Machines like that are what we call **artificial intelligence**, or **AI**.

You probably have one in your pocket. Start typing a text, and your keyboard predicts the next word before you get there. Hold your phone up, and it recognizes your face and unlocks. Finish a YouTube video, and the next one is already lined up. Nobody sat down and wrote rules for any of this. The machine learned it, from huge piles of examples, the way Biscuit learned the hiss.

## The part that isn't cute

There's another side to this. Biscuit decides when to run to the door. Machines that learn the way he does now help decide much bigger things.

Take loans. Upstart, an American lending company, says that in 2025, 91% of its loans were "fully automated, with no human intervention by Upstart."

Or jobs. In a 2021 Harvard Business School study, 88% of employers agreed that qualified candidates for skilled jobs get "vetted out" of hiring because they don't match the exact criteria in a job description. The study points to the software many companies use to screen résumés.

Or school. Since late 2023, a computer has given the first score to students' written answers on Texas's state tests, including reading. People check only some of them. In 2024, school districts asked for 2,758 of those reading scores to be checked again. In 2026, they asked for 64,489. A district pays $50 for every recheck that doesn't change the score, so that's a lot of schools betting the computer got it wrong.

When Biscuit gets it wrong, nobody minds. He gets a pat and goes back to the couch. When a machine gets it wrong, someone might lose a loan, a job interview or a grade, and often nobody can tell them why. You can't ask a dog to explain himself. Most of the time, you can't ask the machine either.

This book is about getting to know that machine: how it learns, what it notices, where it slips, and who pays when it does.

## You don't need to be good at math

You understood Biscuit without any math or code. That's all this book asks of you: first the story, then the name for it. If you forget what a word means, the glossary at the back explains it.

**One promise before we start.** The Johnsons are made up, and so are their relatives and, yes, Biscuit. So are a few numbers I use to make an idea clear, and I'll say so when I do. Everything else is real: the machines, the companies, the studies, the people, and every number about them. Where a machine or a company got something wrong, I haven't hidden it. I give names and dates so you can look things up yourself, and the References section at the end lists where every fact came from. If you finish this book with one new habit, I hope it's that one: checking.

## What's inside

First, how machines learn: from examples with the right answers, by finding groups on their own, and by trial and error. One team of AI players learning hide-and-seek that way found tricks their own researchers didn't know were possible. Then the machine's eyes and voice, including why the same question costs a chatbot more work in Tagalog than in English. Then the decisions machines make about your life, and whether they're fair. Last, the question flips: what does the machine know about *you*?

## Before we begin

**Think about it**

*Who knows what you want before you say it: a pet, a parent, a friend, the person who makes your coffee? Which apps on your phone do the same thing? And who gets it wrong more often, the people or the apps?*

When the Johnsons' TV gets it wrong on Friday movie night, offering a cartoon nobody has watched in years, they just keep scrolling. Most machine mistakes are like that: small, a little funny, easy to ignore. Some aren't.

So let's start with a puzzle. Biscuit couldn't predict the afternoon Sophia came home by car, because he'd never seen an afternoon like it. Yet every morning, the Johnsons' phone predicts how long the drive to school will take, on a morning it has never seen before. How?
