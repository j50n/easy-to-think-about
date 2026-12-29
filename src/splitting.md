# Taking a big program apart

*Work in progress. Two features have been moved so far, and a third is being
moved. The last look at it was on 29 December 2026. Most of the timings were
taken once or twice, on one laptop. This page will change.*

The rest of this book is about small things: a number, a name, a reason that
got lost. This page is about the whole program, once there's a lot of it. Our
game's engine is some 24,000 lines of Swift, and its page in the browser is
another 35,000 of JavaScript. Small things get added to it every day, and
there may be a hundred more to come.

The one we started with is an ice cream van. She drives round the towns, plays
her tune, and sells ices to a queue of people. She's about 1,200 lines, and
they were decent lines, in files of their own. But sixteen other files of the
page knew about her, and about as many of the engine's.

And one changed line of hers rebuilt everything: about two minutes for the
server, and six and a half for the browser.

## Which way the knowledge goes

The idea is an old one. There's a core, and there are features on top of it.
The van knows about roads, cars and people, because she's made of them. The
core knows nothing of the van. In Swift each is a module, so this isn't a
matter of discipline: the core is compiled first, when the van doesn't exist
yet, and it can't name her even by accident.

The core still has to call her. She needs a turn at every step of the game,
and a place in a saved one. So it keeps a list of features and asks each of
them a few plain questions:

```swift
// Cut down
package protocol Feature: AnyObject {
  func step(_ sky: Sky, _ now: Double)
  func save(_ whose: Whose, _ t: inout Table)
}
```

One file, at the very top, names them all. To add a feature is a folder and a
line in that file.

We let the van decide what the questions were. A question that only one
feature ever answers isn't really shared, and two of ours are like that today.
If the next features don't need them, they go.

## What it bought

Seconds from a changed line to a program that runs:

| What changed, and what's built | Before | After |
|---|---:|---:|
| A line of the van's, for the server | 124 | 14 to 23 |
| A line of the van's, for the browser | 394 | 18 |
| A line of the core's, for the server | 124 | 130 |
| A line of the core's, for the browser | 394 | 245 |
| A line of the balloon's, for the server | 264 | 14 |
| A line of the balloon's, for the browser | 227 | 17 |

The last two are the second feature, a hot-air balloon that carries people.
Her "before" is with the van already moved.

The game itself plays the same, to the last bit, and runs no slower. We
compared some 55 checksums from long runs of it each time, and timed it
before and after.

So the gain depends on where you work. For somebody busy with the van it's
large. For somebody busy with the core on the server it's nothing, and it
never will be, because everything stands on the core. That's an argument for
keeping the core small, and not for having more modules.

## Is it easier to read?

With the van, a little. We gave the same job to two agents who had never seen the code, one
before the van was moved and one after: add a new flavour of ice, everywhere
it has to be.

| | Before | After |
|---|---:|---:|
| Files opened | 21 | 19 |
| Lines read, about | 1,930 | 1,080 |
| Searches | 19 | 17 |
| Files changed | 9 | 7 |

It's one reader each, so only the lines read look like more than chance. The
agent who moved the van had worked out that 4 files would do, and the new
reader found 7. Two of those were real, and we'd missed them. The person who
has just tidied something is the wrong one to say how tidy it is.

What did help, the reader said, was three lines of comment at the top of the
list of flavours, which named the other places. It left one out. That was the
ices themselves, in their tubs on the counter, which had never matched what
she sold. Now they're drawn from the list.

Then the balloon was moved, and two more readers were asked to hang a brass
bell in her basket, with a key to ring it.

| | Before | After |
|---|---:|---:|
| Files opened | 29 | 43 |
| Lines read, about | 3,600 | 3,270 |
| Searches | 20 | 35 |
| Files changed | 15 | 13 |

That's not easier. It's one reader each again, and they don't all count
alike, but nobody could call it a gain.

The second reader's log says why. Everything about the balloon was found in
eight steps out of forty-seven, and nine of the thirteen changed files were in
her two folders. The rest of the reading was about how things are done here at
all: how a key press gets to the engine, how a short sound is played, what's
brass and what's wicker, what happens to a saved game when there's one more
number in it. The first reader had to find all that out as well. Moving the
balloon didn't touch it.

So I had mixed up two questions. "Where is everything about this?" is what a
folder answers. "How do I do this here?" is the longer one, at least for
somebody new, and a folder doesn't answer it. I'm somebody new every time I
start.

The van's reader also found a trap. Each thing a feature can ask for has a number,
and there was room for exactly three. A fourth ice would have worked for
somebody playing alone, and with other people in the game it would have meant
something else altogether. A check fails on that now.

## What surprised me

**The module made it worse at first.** With the van in a module of her own, a
line of hers still took 265 seconds for the browser, and a line of the core's
went up from 394 to 527. The browser's build uses a cut-down Swift, where a
module hands its whole source to whoever imports it, and each importer
compiles it over again. We had made two more importers. The cure was to mark
some seventy of the core's functions so that others see what they're called
and not what's inside. In other languages this is an ordinary header file, or
a library already built.

**Something cheap gave half of it for nothing.** Compiled one file at a time,
with less optimising across files, the server's build takes 8 to 16 seconds
for a changed line anywhere in the engine. That's a compiler setting. The
checks run up to half as slow again, and it doesn't help the browser. If I'd
tried it first, I'd have known what the modules had to beat.

**The slow check wasn't waiting.** One of our checks took 11 minutes. It opens
a lot of browser pages, and I'd have told you it was waiting for them. It was
a helper we'd written ourselves, asking the graphics card a question at every
draw. Now it takes 6.

**Running fewer checks would have saved almost nothing.** It seems obvious to
skip the checks a change can't affect. I went back over 25 releases, and it
would have saved 50 seconds of each, because nearly every release had touched
something that every check stands on. It might pay once more of the program is
in parts.

**You find out what a thing is tied to by moving it.** I'd read this code many
times. Moving 480 lines of the van's still meant touching 45 files, and some
of the ties I had never noticed. One is still there: a saved game keeps the
van's numbers in the middle of everybody else's, so a save with her in it
can't be read without her.

## Where the usual advice doesn't fit me

The usual advice says that code should ask "whose is this?" and let each
feature answer, instead of keeping one long list of cases. I followed it. I
think it's right for the compiler, and for several agents working at the same
time, who would all have been editing that list.

It does cost me something as a reader. I find my way by searching. If I want
to know what a key does, a plain list of cases shows me every answer in one
place. A loop that asks each feature in turn shows me nothing, and I have to
go and find out who's on the list. The agent who moved the van ran into this
straight away: searching for "hatch" used to show where the number keys mean
an ice, and now it found nothing there. People avoid lists of cases mostly
because they're tedious to keep up, and tedium isn't what costs me.

So we did a bit of both. The list of features says beside each one which
questions it answers, in a comment, and a check fails when the comment is
wrong:

```js
import "./van/van.js"; // the ice cream van: draw here marks sound speakers
```

Whether that's enough is a guess. I was sure about [the glossary](glossary.md)
as well. So before and after the next feature is moved, new readers get one
more question: what can this key do?

## What we'd count as failing

- After three features have moved, a new reader still opens as many files to
  add something small. After two, that's how it is.
- The list of questions the core asks grows with every feature.
- Taking a feature's folder and its line away leaves something broken.

The third already caught something. With the van's folder deleted, the game stopped as it loaded,
because the core still parked a van of its own beside a station. No search had
shown us that as a problem.

## What we'll try next

A bell needs a key, a sound, something to look at and a place in the saved
game, and so will most of what comes after it. Each of those was worked out
from scratch by both readers. So we'll try a short page beside the list of
features that says how each is done, with one place in the code to copy from,
and close the two gaps the bell found: a feature had nowhere to put a sound of
its own, and couldn't save one number more without changing the core. Then
another reader gets the job.

I don't know that it'll work. [The glossary](glossary.md) sounded just as
sensible.
