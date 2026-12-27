# What we'd like to know next

This book is meant to change. The rules are our best reading of a few small
trials, and better trials should be able to overturn them. It has happened
once already, [before the first version was out](lost-time.md#the-leading-question).
When a rule changes, the history below says why.

## Open questions

- **What's the best cure for scattered tables?** Adding a kind of thing
  still means finding ten places. We could bring them together, or make a
  check fail when one is missed. It's the largest cost we know of and
  haven't mended.
- **Do these rules change what an agent *writes*?** So far we've only
  tested reading. The same job, built with the rules and without them, and
  then handed to new readers, would tell us.
- **Do fewer places to change mean fewer mistakes?** Nobody missed a place
  in our trial, so we need a harder job, or a smaller model.
- **What do readers do, as well as say?** Each reader's searches and files
  are on record. Counting the ones that led nowhere would be better
  evidence than any complaint.
- **Do people lose time on the same things?** We'd guess so, but we haven't
  asked any.
- **Does a long function in a few named pieces help a person?** And does it
  cost an agent anything? We tried one body against 33 helpers, and nothing
  [in between](functions.md#when-people-read-it-too).
- **What finds the callers a change left behind?** In December 2026 our
  own game froze this way. A shared helper, `waterOf()`, came to need an
  argument, `waterOf(bed)`. The agent updated the file it was working in
  and missed calls in two others. The page is plain JavaScript, which
  allows a missing argument, so nothing complained until a player flew near
  a race course and its pools were drawn. Tests drew only what was near
  the places they went. The half of the game with a compiler would have
  refused to build. We plan to try type checks on the page, and to measure
  whether "search for every caller" as a rule does as well.
- **Does it hold on other code?** Ours is one game, written mostly by AI.

If you [run the trial](try-it.md) on yours, we'd like to hear what you
find, above all where it disagrees with us. Open an issue on
[the book's repository](https://github.com/j50n/easy-to-think-about/issues).

## History

- **December 2026.** First version, from 126 readers: 27 with the leading
  question, 45 with the plain one, and 54 on long and short functions.
- **December 2026.** Added: how to break up a long function for people.
