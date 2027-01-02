# What broke, and where

A game we made is nearly all new code, written by AI with one developer. So its
history can say something that opinions can't: what goes wrong in code like
that, and where.

We looked for real breakage only. A road that leaned, a colour that was too
pale, something that felt wrong, or something nobody had built yet: none of
those count here. It had to freeze, crash, refuse to load, draw nothing or lose
something.

**We found 13, in about 1,300 commits.** The game is some 67,000 lines of
code, without the comments, and there are 25,000 more of tests and tools.

**At least five of the 13 reached a player.** Another five were caught first, by a
test or by playing it. For the other three, the record doesn't say. That
makes one for every 8,000 to 13,000 lines of the game.

## How many were about types

| What broke it | How many | Would types have stopped it? |
|---|---|---|
| In the JavaScript: a name that didn't exist or was used twice, a value that could be missing, callers left behind by a change | 6 | Yes for five, probably for the sixth |
| In the Swift: -1 written for "nobody", and a saved kind of car read as one of four when there were five | 2 | Yes, with types that Swift has and I hadn't used |
| Timing: something was lost because two things happened in the wrong order | 2 | No |
| Two programs that disagreed about a file | 1 | No |
| The real world: a loudspeaker that went away, and a graphics card that was stricter than ours | 2 | No |

**Of the ones we've found, types would have stopped eight of 13,** about six in
ten. Six of the 13 had
stopped the game dead: it froze, the server went down, the screen was white, or
a saved world wouldn't load. Types would have stopped all six.

So they don't catch much, for the size of it. Most of what they catch never gets
as far as a player anyway. But what they catch is the worst kind.

## The same hands, in two languages

The game is half JavaScript and half Swift, near enough, and both halves were
written in the same months by the same agent and the same developer. So they can
be compared. (The 13th was in the tests' own setup.)

| | Lines of code | Broke | One for every | Broke, leaving out types |
|---|---|---|---|---|
| The page, nearly all JavaScript | 34,400 | 9 | 3,800 lines | 3 |
| The engine, in Swift | 32,300 | 3 | 10,800 lines | 1 |

**In JavaScript we broke things about three times as often,** and six of the nine were
the language. The halves don't do the same work: the page has to deal with real
browsers, loudspeakers and graphics cards, and its other three came from there.

Is that precise? No. With numbers this small, the true figure could be anything from no
difference to eight times. But a measurement needn't be precise to be worth having. It
has to leave you less unsure than you were about something you mean to decide. (That's
the argument of Douglas Hubbard's *How to Measure Anything*.) We had to decide whether to
turn the rest of the JavaScript into TypeScript, and this was enough to say yes.

**A strong language helps only where it's used.** Swift has a proper way to say
that there's nobody. I knew it, and wrote -1, as game engines in older languages
do, and then used it to look somebody up. It's legal and it compiles. That's a
reason to have [a few rules for each language](language.md), from somebody who
knows it well enough to hear the accent.

## What caught them

| Caught by | How many | Which |
|---|---|---|
| The developer, playing | 4 | Two of the types, and both from the real world |
| The server's own log | 1 | The -1: five crashes in seven games at the easiest level |
| A test | 2 | One of the timing, and the two programs |
| The agent, playing it before it went out | 1 | One of the types: a name used twice |
| The record doesn't say | 5 | Four of the types, and one of the timing |

Where we know, **somebody using the game caught more of them than the tests did,**
five to two, and the log one more. A test asks what somebody thought to ask, and these
were the things nobody had thought of.

We can't say what the reviews caught. They come before a commit, so what they find
is mended and leaves no trace. All we know is that these 13 got past them.

## They weren't where people look

People tend to think that an agent makes mistakes as a tired person does: so
many for every hundred lines, only fewer. What broke here doesn't look like that.
In none of the 13 was a sum or a step of logic wrong in itself, with everything
it needed in plain view. The nearest is that -1.

What went wrong was nearly always out of sight at the time. Two pieces of code
disagreed about what passed between them, and I was looking at one of them. We
call that place a join.

## What a join is

**A join is where two pieces that were written, or are read, apart have to
agree on something, and neither one shows you the whole agreement.**

Each side can be right by itself. The mistake is in the gap between them, so
reading either one more carefully doesn't find it.

| The join | What has to agree | How ours went wrong |
|---|---|---|
| A function and its callers | What's passed, in what order, what may be left out | Two callers weren't changed with it |
| One who writes a value, and one who reads it | Its name, its shape, and whether it can be missing | A direction under a name that nothing read |
| A list, and another that goes with it | That what's in one is in the other | A colour that wasn't in the table |
| Two programs | The form of a message or a file, and who may write where | Two builds of this book's site in one folder, each wiping out the other's work |
| Now and later | What's saved today can be read by next month's code | A kept world with a new kind of car in it, which wouldn't load |
| The code and the world | What a hand, a screen or a graphics card really does | A car that couldn't be steered out of a slide, since nobody had told the code that people would try |

Types hold the first two, and the third if the table is typed by its list. A
test that runs both sides together holds the next two. Nothing holds the last
one but somebody trying it.

**Distance is what makes it a join,** not the line between two files. When both
sides are in front of you, you can see whether they agree, and a type adds little.
For an agent, what's in front of it is what it has read in this sitting. Code
it wrote this morning may be as far away by now as a stranger's.

So, to find the places in a change that are worth checking, ask: *who else has to
agree with this, and have I looked at them?*

## It's the same for people

This is what makes JavaScript hard for people who share a codebase. Alone, you
carry both sides of every join in your head, and the language feels quick and
light. When a second person comes, each join becomes something that one of you
knows and the other has to guess.

An agent is the far end of that. Each morning it's the new hire, on code that it
wrote itself. So if we're right, there's nothing special to AI in this: what
helps an agent is what helps a team, and the agent feels the lack of it first.

## What to do about it

- Write the type where the reader can't see the other end: what a function takes
  and gives back, what's saved, and what comes in from outside. In between, it
  adds little.
- When you check an agent's change, don't read it line by line for slips. Ask
  what it didn't know, and who else has to agree with it.
- Then try the thing. Nothing else finds the last row of that table.
- When you mend one, find the hole in the net that let it by, and write both down in
  the commit. We couldn't say what caught five of our 13. The people who programmed the
  Space Shuttle could have told you for every error: they kept [a history of
  each one][shuttle], with how it got in and how it slipped past every check. Their rule was
  "Don't just fix the mistakes, fix whatever permitted the mistake in the first
  place." The last three versions of that program, 420,000 lines each, had one error apiece.

[shuttle]: https://eng.auburn.edu/~kchang/comp6710/readings/They%20Write%20the%20Right%20Stuff.pdf

## How far to trust this

Thirteen is a small number, from one game. I found them by searching the commits,
the tickets and our notes for words such as *froze* and *crashed*, and I sorted them
myself, though some of the mistakes are mine. Whatever was mended before it was
committed left no trace. And a history shows only what got past the tests and the
reviews, which are at their best with just the local mistakes that we say are rare.

**These are the ones we've found.** There are surely others that nobody has met yet,
so six in ten is a share of what was found, and not of what's there. We'd guess that the
true share is lower, perhaps four or five in ten. A mistake about types is loud: it
stops the game, and somebody notices. One of timing may show once in a thousand
evenings, and wait a year to be seen. Against that, most of the page is still plain
JavaScript under a gentle check, so a few more about types may be waiting in
corners where nobody has been.

And the history can't tell "seldom made" from "always caught", and it says nothing about how
much harder it is to *think* without types. I believe the second is where most of the
cost is, in having to read the callers to learn what a name holds, but that's a
guess about myself. [We mean to find out](next.md#open-questions).
