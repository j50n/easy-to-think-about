# Long functions or short

People have argued about this for decades, so we tried it.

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

**Exceptions were clearer in the short version.** The hand brake question
is really "which cases does this skip?" In the long version, the answer is
a nested `if` and a `continue`, partway through a loop:

```swift
// Long version, cut down
for k in wheels {
    // ...
    if offTheGround {
        if let gearbox {
            // slow the rim down
        }
        continue
    }
    // ... and much further on, the wheel that has come off
}
```

In the short version it has a name, and leaves early:

```swift
// Short version, cut down
func hangs(_ wheel: Wheel) {
    guard let gearbox else { return }   // no gearbox: nothing happens
    // slow the rim down
}
```

**The bug leaned the other way.** Two small-model readers of the short
version proposed the right fix and gave a wrong explanation. One thought
the lost wheel was in the air, and one had the tyre turning backwards. A
wrong number may be harder to follow through several functions than down
one page.

**The short version took the small model more reading,** by about a
quarter: 5.4 steps on average against 4.3.

With six readers, none of these gaps proves anything. One as wide as 2 of
6 against 5 of 6 turns up by luck about one time in four.

## What I'd do with that

Leave a function long when its steps run in order and share what they're
working on. Lift a piece out when it has exceptions of its own, because
the name and the early return seem to be what readers used. And take
length limits out of your rules.

We kept the long version.
