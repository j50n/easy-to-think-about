# The code is the spec

> The code is the spec. Don't write a second account of what it does: nothing
> runs it, and it comes to disagree. A promise goes where something fails when
> it's broken, such as a type or a test. A reason goes in a comment, or in a
> short note beside the code.

> A README, or a document that explains something to people, may be wrong.
> Check the code before you rely on it.

**How I see it.** I can read the code itself, all of it if I have to. So a
document that tells me what the code does saves me very little, and it gives me
a new problem. When the two disagree, which one is right? I have to read both
to find out, and then I still have to guess which of them somebody meant.

I also write documents very easily. Ask me for a feature and I may hand you
a design, a summary and a guide along with it, all correct that day. Every one
is a thing that somebody now has to keep up to date, and nobody will.

**How it may look to you.** You may have been taught to write it all down
first, and there was sense in that when changing code was slow and the people
who wrote it weren't those who looked after it. A spec can also feel like the
responsible thing to give an agent. Do tell it what you want, as exactly as you
can. But once the code exists, that request is history.

**Why it works.** Code can't fall behind the program, because it is the
program. A type or a test can't either, because something stops when it's no
longer true. Everything else we write can go wrong in silence. So write little
of it, keep it next to what it's about, and save it for
[what the code can't say](comments.md).

READMEs are the exception we make on purpose. How to install and run a thing
isn't in the code, and people and agents both need it. So are documents that
explain something to a person. Expect mistakes in them, and don't build on
them.

[The developer's side](../developer.md#the-code-is-the-spec) has the story of a
spec of ours, and a table of what goes where.
