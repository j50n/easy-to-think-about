# What cost readers time

Every reader was a fresh agent. It got the code, one job, and no notes
about where things were. The jobs were small and ordinary:

1. **Change a number.** Make the tank's shell drop faster as it flies.
2. **Add a thing.** Plan an ice cream van that drives itself round the
   towns.
3. **Explain something.** "Nobody was shooting at me, and suddenly my
   plane was a wreck." What are all the ways that can happen?

Each prompt ended by asking what had cost the reader time. We asked it in
two ways, and got two different answers. The second is the one to go by.

## The plain question

> End with a section "What cost me time": whatever made this harder or
> slower than it should have been, the most costly first.

Nine readers, three to a job, worked on the code as it was before the
cleanup. For each job, all three put the same kind of thing first:

| Job | First on every list |
|---|---|
| Change a number | The fall of a shell was a bare `9.81`, or `4.905`, in five files, among many `9.81`s that were something else |
| Add a thing | What there is to know of each kind of car was in about ten tables, with nothing to say that the others were there |
| Explain something | Ten different tests ended in one flag that said "crashed", and the reason was lost |

So at the top were facts that had to be put together from pieces, and a
fact that had been thrown away. Further down the lists came:

- **What the code takes for granted.** Two of the three who planned the
  van had to work out that cars in the towns never stop. It was "only
  visible by reading all of" one file.
- **Very long lines.** Two readers said that search results cut them off,
  or left them out. Our longest line had 1,218 characters.
- **Words with several meanings.** Two readers said that searching for
  "shell" or "fall" brought back mostly other things.

Nobody complained that a comment was wrong. Nobody mentioned the length of
a function, though one mentioned large files.

## The leading question

The first time, we had asked for this instead:

> "Where I lost time": each name, file or comment that sent you to the
> wrong place or that you had to open something else to understand.

It's nearly the same question, but it names three suspects. On the same
code and the same jobs, nine readers with that prompt answered quite
differently:

| Readers who complained of | Leading question | Plain question |
|---|:---:|:---:|
| A name | 8 of 9 | 2 of 9 |
| A comment | 9 of 9 | 0 of 9 |

I counted 157 complaints from 27 readers who had the leading question.
Half were about names, and I wrote a first version of this book that said
so in its first line. Then a reader of the draft pointed out that we'd
asked for names, so we ran the trial again.

The bad names were real. Until I renamed it, every reader with that prompt
who was asked what wrecks a *plane* objected that `Crash.swift` was only
about cars. But an irritation isn't a cost. Among the three with the plain
question, one opened that file. It was about a twentieth of all that the
reader looked at, and its list of costs doesn't mention it.

This matters beyond our game. If you ask an agent to look for bad names,
or long functions, or missing comments, it will find some. That tells you
that they're there. It doesn't tell you that they're what's slowing
anybody down.

The plain question has a limit as well. It tells you what readers *say*
cost them most, and we can't measure that directly.

## Where names and comments do matter

So names and comments come lower in our rules than they did, but they're
still there.

**One word for several things** is the one that readers raised without being
asked. Agents find their way by searching, and a word with four meanings
brings back all four. `traffic` was a class, a constant, a step of the
simulation, and a question the page could ask. After the cleanup, when the
bare `9.81`s were gone, all twelve readers who changed the shell's fall (six
of them [with a glossary](glossary.md)) complained of the next thing down:
"shell" and "falls" each meant other things as well.

The other kinds came up mostly when we asked for them, though several
readers found each one independently:

- **A name that has come to mislead.** `Crash.swift` is one. Another was a
  value called `left`, which meant an abandoned car and not a direction.
  Names like these are often right on the day they're given. Then the code
  grows, and the name stays.
- **A comment that claims to be complete.** One table was headed "What
  there is to know of each make" of car. Other files had tables like it,
  which is the very thing that the van's planners put first.
- **A comment that has gone stale.** One said that you can't get into the
  town's cars. Once, that was so. Readers had to go and find out.

A comment can save time, too. After the cleanup, one said in passing that
the airfield's gun "has its own sum". A reader listed it unasked, as a thing
that had helped.
