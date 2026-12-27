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

## When people read it too

All 54 answers came from AI readers. A person holds less in mind at once,
and may want a function in pieces that an agent reads happily whole. This
section is j50n's advice. We haven't measured it.

He has maintained code of his own for a decade, and some of its functions
are long. They aren't harder to read, he says, until they get really big.
What makes one hard sooner is complicated data: many values, each depending
on the others, so that you can't follow one without following them all. If
that's the trouble, untangle the data first. Pieces that all reach into the
same tangle are no easier.

A limit on length can do harm here. Splitting often makes code better, when
the function has pieces to find. When it hasn't, and a number forces the
split anyway, the cuts fall in the middle of an idea. Then the reader has to
put the function back together before they can begin to understand it. (Our
agents managed about as well with 33 pieces as with one. A person might
not.)

If it's just big, break it where the ideas break: a few pieces, each of
which makes sense by its name. Our short version had 33, which is a pile and
not an outline. Then keep the pieces together, so that it's still plainly
one thing. They can be private functions beside the one that uses them, or
in a namespace of their own. Where they'd all pass the same six values
around, use a small type that holds what they share:

```swift
/// One wheel, for one step of the car.
private struct WheelStep {
    let wheel: Wheel
    let car: Car
    let road: Road

    func run() -> Forces {
        let load = pressOnTheRoad()
        let grip = gripUnder(load)
        return push(grip) + drag(load)
    }

    private func pressOnTheRoad() -> Load { /* ... */ }
    private func gripUnder(_ load: Load) -> Grip { /* ... */ }
    // ...
}
```

A person can read `run` and stop there, or go down into the one piece they
came for. Nothing outside sees the pieces, so nothing else comes to depend
on them. The pattern is an old one: Kent Beck called it a method object.

Two cautions, from me:

- **Don't let the type become a bag of variables.** If every piece can
  change what's shared, then the order they run in matters and nothing says
  so. Set what's shared once, and pass on what a piece works out by
  returning it, as `load` is here.
- **It's for people, so do it where people read.** If only agents work on
  the code, and the function holds together at the size it is, our trial
  found nothing to gain.
