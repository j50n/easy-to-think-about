# What the cleanup bought

The complaints were the to-do list. I went through them, changed 49 files,
and gave new readers the same three jobs. Apart from some of its messages,
the game does exactly what it did before: about fifty automatic checks
came out identical, to the last bit.

## One change: five files to one

Gravity's pull on a tank shell was written out wherever somebody had
needed it: in the shell's flight, in the computer tanks' aim, in the
airfield gun's aim, in the page's aiming help, and in the tests. One of
the five was in disguise:

```swift
// The airfield gun's aim. This is gravity, halved.
Vec(0, 4.905 * t * t, 0)
```

Search for `9.81` and you miss it. Now there's one number that all five
read, and the aiming formula that was in three of them is written once,
beside it:

```swift
static let speed = 365.0, falls = 9.81, life = 8.0
```

"Make the shell drop faster" went from edits in five files to one edit of
one number, and all three new readers gave exactly that answer.

**A caution.** The readers *before* the cleanup found all five places too.
So the change became smaller, and we can't say that it became safer. Fewer
places should mean fewer chances to miss one, but in this trial nobody
missed one.

## One question: from no answer to an answer

"What wrecked my plane?" The engine knew. It tested for ground, water,
trees, trains and more, one after another, and then it passed on only that
there had been a crash.

Before, all three readers said that no output named the cause. They
suggested ways to narrow it down from a recording, and admitted that
several causes would look the same.

The fix was a list of causes, with the cause carried along in the event.
After, all three readers could say where to find it, though two noticed
that the game's own diary still left it out. (It doesn't now.) Players got
something as well, because the game can now tell you: "The tree won."

I'd look for this first in other code. A program often knows exactly why
it did something, and throws the reason away one line later.

## What didn't change: the reading

I expected the cleanup to make the jobs quicker to read into. It didn't.

| Job | Steps before | Steps after |
|---|---:|---:|
| Change a number | 23 | 28 |
| Add a thing | 48 | 44 |
| Explain something | 34 | 36 |

A step is one search or one look at a file, averaged over three readers.
The readers differed from each other by more than these averages do, so
take this as "no change that we could see".

It makes sense afterwards. A careful agent reads all round a change to see
what depends on it, however tidy the code is. The gain comes when it has
finished reading and has to act.

## The complaints that came back

I didn't fix everything in the first pass, which made an accidental
control group. What I'd fixed disappeared from the new readers' lists: the
disguised number, `muzzle`, `Raider`, `Crash.swift`. What I hadn't got to
came straight back: `traffic`, and `left`.

There was a new complaint, too. I had named the shell's gravity `falls`,
and all three readers of that job objected, because `falls` was already a
bullet's drop and a walking person's falling speed. I'd broken the rule
about names while tidying names. That's why it says to search first.

## The bug I made

I removed a table called `DRIVES` and missed one place that used it, in a
branch that ran only when a town driver spoke near you. It would have
thrown an error in the middle of the game. Every test passed.

All three readers who were planning the ice cream van came across that
line, and all three reported it, though nobody had asked them about bugs.

JavaScript has no compiler to catch that, so a check for undefined names
now runs before every release. The order of work I'd recommend is to tidy,
to test, and then to have somebody new read it.
