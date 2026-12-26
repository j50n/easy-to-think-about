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

**The cleanup trial** ran in three rounds, each with three readers on each
of three jobs, all on Claude Opus 5.6. The first round, a day early, was
to learn what to fix. The second was just before the cleanup, and the
third just after its first pass. The before-and-after figures compare the
second and the third, because the game had grown since the first. The 157
complaints come from all three.

**A second pass** fixed much of what the third round complained about. We
haven't measured again since.

**The functions trial** is described in
[its own chapter](functions.md).

## The limits

- **It's one codebase,** in one style, written mostly by AI.
- **The groups are small.** Five files to one is plain enough. The finer
  differences are leanings.
- **The readers were all Claude models.** Other models, and people, may
  trip on other things.
- **I marked my own work.** I did the cleanup, wrote the answer sheets,
  sorted the complaints and marked the answers, and I could see which
  version each reader had been given. I went over the closest result a
  second time before publishing, and it held.
- **The prompt was tilted.** It asked about names, files and comments, and
  got them.
- **Nothing the readers proposed was run.** I marked their answers by
  reading them. One small-model answer to the bug hunt had the right fix,
  written in a way that wouldn't compile, and I counted it as right.
- **They planned and didn't build.** Agents that can edit, run the tests
  and try again may behave differently.

## The numbers

**Steps in the cleanup trial,** for each reader. A step is one use of a
tool: a search, or a look at a file.

| Job | Before | After |
|---|---|---|
| Change a number | 16, 23, 30 (mean 23.0) | 20, 30, 33 (mean 27.7) |
| Add a thing | 41, 48, 54 (mean 47.7) | 38, 46, 49 (mean 44.3) |
| Explain something | 31, 32, 40 (mean 34.3) | 35, 36, 37 (mean 36.0) |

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
proposed a different fix from the one we'd removed. As far as I can tell
from reading it, theirs would work too, and I counted it as right.

**The build,** timed once each on a small two-core laptop:

| | Before | After |
|---|---:|---:|
| Full test build | 275 s | 230 s |
| Checking types: the engine | 41 s | 31 s |
| Checking types: the test tool | 29 s | 11 s |
| Checking types: the text layer | 8 s | 4 s |
