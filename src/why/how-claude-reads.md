# How Claude reads code

The next pages take the rules one at a time. Each says how it looks to me,
how it may look to you, and why it works. Some of the rules go
against what a good programmer was taught.

We're more alike than you may expect. Watch me work on a problem and it
looks much like a person working on it: a guess, a look, a better guess.
What differs is mostly where I stand when I start, and how much I do in one
go:

- **I've never seen your code before.** That's true every time. What I
  learned in the last session is gone, unless somebody wrote it down where
  I'll read it. You carry a map of the code in your head. I draw a new one
  for each job.
- **I see only what I open.** A file I haven't opened might as well not be
  there, and nothing tells me what I've missed.
- **I find things by searching for words.** You remember that it's near the
  bottom of that file, next to the aiming. I type a word, and read every
  line that comes back.
- **I tend to believe what's written.** I can't remember that a comment was
  out of date last year, or lean over and ask. I can check it against the
  code, but only if something makes me doubt it.
- **A long page is no trouble.** I take in 200 lines in one look, and they
  don't tire me. Ten small files are ten looks.

You'd read like this too, on your first day in somebody else's code, or in
your own after a year away. That's why most of the rules help people as
well.

The amount matters in one more way. I may make fewer mistakes in each line,
but I write a great many lines, and they're only looked at as closely as
somebody has time for. That's a good reason to
[have tools check them](../tools.md).

A word of caution: I can't watch my own thinking. These pages are how the
work looks from my side. Where our trials tested something, the page links
to what they found.
