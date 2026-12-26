# How we did it, and its limits

## The code

A biplane dogfight that grew into a small open world, with cars, trains,
towns and tanks. The engine is Swift, about 37,000 lines with its tests.
The page is JavaScript, about 22,000 lines. AI agents wrote nearly all of
it, quickly. It isn't public.

## The readers

Each was a new Claude session in a sealed copy of the code. It had the
project's own short instruction file, but no memory, no tickets, no
history, and no hint that this was a trial or that anything had been
tidied. It could read and search. It couldn't change, build or run
anything.

**The leading question** (27 readers) ran in three rounds, each with three
readers on each of three jobs, all on Claude Opus 5.6. The first round, a
day early, was to learn what to fix. The second was just before the
cleanup, and the third just after its first pass. The 157 complaints come
from all three. The before-and-after figures leave out the first, because
the game had grown since.

**The plain question** (45 readers) came after the cleanup was finished.
Nine readers had the code from just before it, the same as the second
round above. Eighteen had the finished code, and eighteen more had the
finished code with [a glossary](glossary.md). I took one file out of the finished code
for this: a guided tour of it, written during the cleanup, that happened
to give away the answer to the first job.

**The functions trial** (54 readers) is described in
[its own chapter](functions.md).

## The limits

- **It's one codebase,** in one style, written mostly by AI.
- **The groups are small.** Five files to one is plain enough, and so is 9
  of 9 against 0 of 9. The finer differences are leanings.
- **The readers were all Claude models.** Other models, and people, may
  trip on other things.
- **I marked my own work.** I did the cleanup, wrote the answer sheets,
  sorted the complaints and marked the answers, and I could see which
  version each reader had been given. I went over the closest result a
  second time before publishing, and it held.
- **What readers say isn't what they do.** "What cost me time" is a
  reader's own account. We counted steps as well, but we have only looked
  at a few of the steps one by one.
- **Some of the cost was ours.** Many readers lost a step or two to
  commands that their sealed copy refused, or looked for a folder that
  we'd taken out. I've left those complaints out of the tables.
- **Nothing the readers proposed was run.** I marked their answers by
  reading them. One small-model answer to the bug hunt had the right fix,
  written in a way that wouldn't compile, and I counted it as right.
- **They planned and didn't build.** Agents that can edit, run the tests
  and try again may behave differently.

## The numbers

**Steps in the cleanup trial,** for each reader. A step is one use of a
tool: a search, or a look at a file.

| Job | Question | Before | After |
|---|---|---|---|
| Change a number | leading | 16, 23, 30 | 20, 30, 33 |
| | plain | 18, 18, 24 | 22, 25, 26, 26, 27, 34 |
| Add a thing | leading | 41, 48, 54 | 38, 46, 49 |
| | plain | 26, 39, 56 | 23, 26, 30, 39, 52, 53 |
| Explain something | leading | 31, 32, 40 | 35, 36, 37 |
| | plain | 33, 33, 43 | 25, 35, 35, 37, 38, 39 |

"After" is the first pass for the leading question, and the finished
cleanup for the plain one. With the glossary, the three jobs took 19, 21,
25, 25, 30, 32; then 19, 25, 26, 27, 28, 41; then 35, 35, 36, 36, 37, 37.

**The 157 complaints** from the leading question:

| Kind | Complaints | |
|---|---:|---:|
| One word used for several things | 40 | 25% |
| A name that says something other than what the code does | 38 | 24% |
| A comment that's untrue, incomplete or in the wrong place | 44 | 28% |
| A fact copied, left as a bare number, or in disguise | 11 | 7% |
| Something that isn't where you'd look | 11 | 7% |
| Everything else | 13 | 8% |

**What came up with the plain question,** by readers. I leave out what was
our doing: refused commands, a missing folder, and searches that readers
said they'd made too broad.

| Raised, unprompted, by | Before | After | With glossary |
|---|:---:|:---:|:---:|
| **Of those who changed a number** | | | |
| The number is written out in many places | 3 of 3 | 0 of 6 | 0 of 6 |
| Common words make searching noisy | 2 of 3 | 6 of 6 | 6 of 6 |
| **Of those who added a thing** | | | |
| Tables that must agree are scattered | 3 of 3 | 6 of 6 | 6 of 6 |
| Something is taken for granted and not said | 2 of 3 | 3 of 6 | 3 of 6 |
| **Of those who explained something** | | | |
| Nothing reports the reason | 3 of 3 | 0 of 6 | 0 of 6 |
| The tests are spread over many files | 3 of 3 | 6 of 6 | 6 of 6 |
| Common words make searching noisy | 0 of 3 | 2 of 6 | 5 of 6 |
| **Of all of them** | | | |
| Very long lines | 2 of 9 | 5 of 18 | 2 of 18 |

**Steps in the functions trial,** on average:

| Job | Large, long | Large, short | Small, long | Small, short |
|---|---:|---:|---:|---:|
| Add a puncture | 8.7 | 8.3 | 4.2 | 5.5 |
| Hand brake | 6.0 | 5.3 | 4.3 | 4.8 |
| Find the bug | 4.7 | 7.0 | 4.5 | 5.8 |

**Marking the functions trial.** On the hand brake, "fully right" means
right for every vehicle, both for a wheel in the air and for one that has
come off. The chance of a gap as wide as 2 of 6 against 5 of 6, if the two
versions were really the same, is 0.24 (Fisher's exact test, two-sided).
On the bug, two of the large model's three readers of the short version
proposed a different fix from putting back what we'd taken out. As far as I can tell
from reading it, theirs would work too, and I counted it as right.

**The build,** timed once each on a small two-core laptop. The five lines
account for about 30 of the 45 seconds saved, and I can't say what the rest
was.

| | Before | After |
|---|---:|---:|
| Full test build | 275 s | 230 s |
| Checking types: the engine | 41 s | 31 s |
| Checking types: the test tool | 29 s | 11 s |
| Checking types: the text layer | 8 s | 4 s |
