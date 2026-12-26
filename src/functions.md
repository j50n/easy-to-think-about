# Long functions or short

One function drives every car in the game. It runs to 207 lines: where
each wheel is, how hard it presses on the road, how it grips, what the
engine does. I wrote it a second way, as 16 lines and 33 helpers. The file
went from 653 lines to 773. Both versions gave identical results in eight
driving checks, to the last bit.

Then new readers got one of three jobs, on one version or the other:

- **Add a puncture.** Say exactly what to change so that a flat tyre rides
  low, grips half as well, and drags. There are two kinds of tyre code,
  and it would be easy to change only one.
- **Answer a question.** How hard can the hand brake hold each of five
  vehicles? What does it do to a wheel in the air, or to one that has come
  off?
- **Find a bug.** We removed one check, the same one from both, and
  described only what a player would notice.

For each job and each version there were three readers on a large model
(Claude Opus 5.6) and six on a small one (Claude Haiku 5.5). That makes 54
answers. I wrote down the right answers, and my prediction, before any of
them ran.

## What happened

| Fully right | Large, long | Large, short | Small, long | Small, short |
|---|:---:|:---:|:---:|:---:|
| Add a puncture | 3 of 3 | 3 of 3 | 6 of 6 | 6 of 6 |
| Hand brake: in the air, or come off | 3 of 3 | 3 of 3 | **2 of 6** | **5 of 6** |
| Find the bug, and explain it | 3 of 3 | 3 of 3 | 6 of 6 | 4 of 6 |

**The large model got everything right both ways.**

**My prediction was wrong.** I expected the small model to forget one kind
of tyre when the two were far apart in a long function. Nobody forgot.

**The short version did better on special cases.** The hand brake question
is really "which wheels does this skip?" In the long version, the answers
are two branches, each with a `continue`, partway through a loop:

```swift
// Long version, cut down
for wheel in wheels {
    // ...
    if wheel.isOffTheGround {
        if let gearbox {
            // slow the wheel down
        }
        continue
    }
    // ...
    if wheel.hasComeOff {
        // scrape along on the hub
        continue
    }
    // ...and so on, on the road
}
```

In the short version, each case has a name and leaves early:

```swift
// Short version, cut down
func spinInTheAir(_ wheel: Wheel) {
    guard let gearbox else { return }
    // slow the wheel down
}
```

(I've changed some names, to make sense here.)

**The long version did better on the bug.** Two small-model readers of the
short version proposed the right fix and gave a wrong explanation. The
large model explained it every time, but needed more steps in the short
version: 7.0 on average, against 4.7. The check we'd removed kept a wheel
that has come off from dragging on the one beside it. In the long version,
the cause and the effect are on one page. In the short version, they're in
different functions.

**The short version took the small model more reading** on all three jobs:
5.4 steps on average, against 4.3.

None of these gaps proves anything. With six readers a side, one as wide
as 2 of 6 against 5 of 6 turns up by luck about one time in four.

## What I'd do with that

Don't use length to decide. This function is four times as long as a
common linter allows by default (ESLint's rule stops at 50 lines). If
length by itself did great harm, splitting it should have shown a clear
gain, and it didn't. (A small gain could hide in groups of this size.)

Decide by what the pieces are. Steps that run in order and share what
they're working on can stay together. A special case is worth a name and
an early return, though our evidence for that is only a hint.

We kept the long version.
