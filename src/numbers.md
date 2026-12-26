# Limits, and the numbers

## How far to trust this

- **It's one codebase,** with one style, written mostly by AI.
- **The groups are small:** three readers a job in the cleanup trial, and
  three or six in the functions trial. The large effects are plain enough
  (five files to one). The small ones are leanings.
- **The readers were all Claude models.** People may trip on different
  things, and so may other models.
- **I marked my own work.** I did the cleanup, wrote the answer sheet and
  marked the answers, and I could see which version each reader had. I
  went back over the closest result before publishing it, and it stood.
- **Nothing the readers proposed was run.** I marked their changes by
  reading them. One small-model answer to the bug hunt had the right fix
  in code that wouldn't compile. It's counted as right.
- **"The bug, explained" is a judgement.** Several answers were loose
  about sizes. I marked down only the two that had the cause or its
  direction wrong.
- **The jobs only asked for reading and planning.** Agents that edit, run
  tests and try again may behave differently.

## The cleanup trial

Steps (searches made and files opened) for each reader, all on the large
model:

| Job | Before | After | Mean before | Mean after |
|---|---|---|---|---|
| Change a number | 16, 23, 30 | 20, 30, 33 | 23.0 | 27.7 |
| Add a thing | 41, 48, 54 | 38, 46, 49 | 47.7 | 44.3 |
| Explain something | 31, 32, 40 | 35, 36, 37 | 34.3 | 36.0 |

## The functions trial

Mean steps for each reader:

| Job | Long, large | Short, large | Long, small | Short, small |
|---|---|---|---|---|
| Add a puncture | 8.7 | 8.3 | 4.2 | 5.5 |
| Hand brake | 6.0 | 5.3 | 4.3 | 4.8 |
| Find the bug | 4.7 | 7.0 | 4.5 | 5.8 |

On the hand brake, "fully right" means right for every vehicle, both for
a wheel in the air and for one that has come off. The chance of a gap as
wide as 2 of 6 against 5 of 6, if the two versions were really the same,
is 0.24 (Fisher's exact test, two-sided).

In the bug hunt, two of the three large-model readers of the short
version proposed a different fix from the one we had in mind. It would
stop the skid as well, by a different route, so it's counted as right.

## The build

| | Before | After |
|---|---|---|
| Full test build | 275 s | 230 s |
| Checking types, engine | 41 s | 31 s |
| Checking types, test tool | 29 s | 11 s |
| Checking types, text layer | 8 s | 4 s |

Each was timed once, on a small two-core laptop.
