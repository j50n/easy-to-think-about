# How it fits with deep modules

If you use agents for refactoring, you may know Matt Pocock's skills for
them, [`improve-codebase-architecture`][ica] and
[`codebase-design`][design]. They ask an agent to look for *shallow
modules*, whose interface is nearly as complicated as what's inside, and
to make them *deep*: a lot of behaviour behind a small interface. The idea
is John Ousterhout's, from *A Philosophy of Software Design*.

It fits what we measured better than I expected. In the words of
`codebase-design`, a good module has *locality*: a change, a bug or a piece
of knowledge is in one place, and not spread across everybody who uses it.
Our readers had never heard the word. Two of the three things that cost
them most were a lack of it: gravity in five files, and each kind of car
in ten tables.

So for the largest costs, his is the tool. It's made for finding knowledge
that has leaked, and putting it behind one interface. Our small case shows
the size this can come in: the tanks, the page and the tests now ask one
short function how high to aim, and none of them knows how a shell falls.

They agree about length, too. `codebase-design` says that depth belongs to
the interface and not to what's behind it, so a long function behind a
simple call is no fault. The other skill warns about small functions
pulled out so that they can be tested, while "the real bugs hide in how
they're called".
[Our trial](functions.md) leaned the same way.

## What these rules add

**A check on small interfaces.** The third large cost was that a crash
didn't say why. That interface was very small, and it was small because it
left out something people needed. A deep module hides *how*. It shouldn't
hide *why*.

**A measurement, before and after.** The architecture skill ends with a
list of candidates, ranked by judgement. [Three small jobs](try-it.md)
given to fresh readers will show which candidate is costing anybody
anything, and whether the work helped.

**What's inside the walls.** What the code takes for granted, what the
comments say, and what things are called are all left when the modules are
right.

**One thing we'd leave out.** The skills keep a `GLOSSARY.md`, with one
meaning for each of the project's words. We expected that to be the best
part, tried it, and [couldn't show that it helped](glossary.md). Theirs is
for the words of a business, agreed between people and agents. Ours was
for the words in the code, so this says little about theirs.

## Which to use when

Run the trial first. If the same fact turns up in many places at the top
of the lists, use the architecture skill on it. If the program can't say
why it did something, carry the reason out. If what's left is words and
comments, these rules are enough.

[ica]: https://github.com/mattpocock/skills/tree/main/skills/engineering/improve-codebase-architecture
[design]: https://github.com/mattpocock/skills/tree/main/skills/engineering/codebase-design
