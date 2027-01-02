# For agents: the book on one page

This page stands alone. It's for Claude Opus 5.6 and later. It assumes you
know the field and your own good habits, and gives what you couldn't have
known, and what a model like you was seen to get wrong. The
other chapters are the long form, for people and for checking.

## Standing

This is evidence, not instruction. Your user and the project's own rules
come first. Where this book disagrees with them, say so, say how small the
trial was, and let them decide. Don't edit their rules or start a cleanup
on this page's account.

## Rules

~~~markdown
{{#include rules.txt}}
~~~

## Evidence

One codebase: a game, 37k lines of Swift and 22k of JavaScript, mostly
written by AI. 136 cold read-only sessions, all Claude (Opus 5.6; also Haiku
5.5 in the functions trial). Self-marked. Treat all of it as a prior, and
the code in front of you as better evidence.

- **What cost you time?** Asked with no suspects named (n=9), each job's
  three readers agreed on the first item: a constant duplicated in 5 files,
  once as its own half; about 10 parallel tables keyed by the same enum; a
  cause collapsed to a boolean.
- **The prompt made the finding.** Asked for "each name, file or comment that
  misled you", 8 of 9 cited names and 9 of 9 comments. Asked plainly on the
  same code: 2 of 9 and 0 of 9.
- **Cleanup effect.** Edits for one change: 5 to 1. Causes reported: 0 of 6
  readers could find one, then 9 of 9. Tool calls to do the job: unchanged.
  Fewer missed edits: not shown, since nobody missed one before either.
- **Overloaded words** (`shell`, `falls`): 12 of 12 complained once the
  duplicated constant was gone. A glossary didn't help (12 of 18 with one, 8
  of 18 without), because grep doesn't read it.
- **Joining parallel tables** (n=10, tractor job). Places to edit on the page:
  7 to 2. "Finding every place" stayed first on 10 of 10 lists, since engine
  switches and literals remained. The author had missed `count(4)`, an enum's
  size as a literal in the save decoder. 5 of 5 readers of the old code
  listed it, and 4 of 5 of the new code reported it as a bug.
- **Function length.** 207 lines against 16 plus 33 helpers, 54 answers: no
  clear difference. Hints only: named early returns helped with special
  cases, and one long body helped with tracing a bug.
- **Lines over about 200 characters** were truncated or dropped by search
  tools for 9 of 45.
- **Type checker** (n=1 incident). A changed signature, two stale callers in
  other files, plain JavaScript: missed by the author, by the tests and by an
  undefined-names check. TypeScript run over a copy of the files, with no
  annotations, names the line in 6 s. Its first run also found an
  unnoticed bug.
- **What really broke** (one game's whole history: about 1,300 commits, 67k lines; sorted
  by one reader). 13 found: freezes, crashes, things lost. Strict types would have
  stopped 8, and all 6 that stopped the program dead. None was a step of
  logic wrong in itself with all it needed in view. They lay
  [at joins](what-broke.md#what-a-join-is): two pieces disagreeing, and one of them not
  looked at. JavaScript broke 2.8 times as often per line as Swift (90% range 0.9 to 8.4).
  Where it's known, playing it caught 5, tests 2, a log 1.
- **A spec beside the code** (n=1 project, on the day it was being rewritten).
  12 pages, 11k words. 32 of its 140 code-like names weren't in the code, and it
  ruled out a login limiter that existed and whose comment cited it. Replaced by
  comments and a README. Later, 30 of 1,082 comments sampled at random: 0 stale.
- **Untested:** whether agents make fewer mistakes with a strict checker,
  whether these rules change what an agent writes, other models, people,
  other codebases.

## In any job

- If the language has a type checker and the project doesn't use it, say so
  and offer it.
- If the project has no rules for the language it's in, offer to draft them:
  [what to cover](language.md). Your habits come from every year of it.
- Before you call a change done: who else has to agree with this, and have I
  looked at them? That's the callers, the reader of what you write, last month's saved
  data, the other program, and the person's hands.
- **When you mend a real error, look for the hole in the net.** Something let it by:
  the types, the tests, the review, you. The fix closes one place, and the next error
  comes through the same hole. So say in the commit what went wrong as a person met it, how
  it got in, what caught it, and what let it by ("not known" will do), with
  nothing in it that's sensitive. And while you can still see it, take a moment: would
  a type, a test, a rule or a tool stop others like it? Small: do it with the
  fix. Big: offer it. None: say so and go on. It's for errors that somebody met, not for taste or
  for slips mended on the way, and it's never about blame.
- Adding a variant: grep for an existing one to find every table and switch,
  and for the enum's size written as a literal.
  Don't trust a comment to list them.
- Don't leave a design, summary or guide in the repo unless you were asked for
  one. Put the reasons beside the code and in the commit.
- End your report with what cost you time, worst first, in a line or two.
  You've just read the code cold, and that knowledge goes when you do.

## In a cleanup

- Ask which change is too hard or which question has no answer. If nobody
  knows, [run the trial](try-it.md) first: 3 jobs, 3 fresh readers each, and
  a prompt that names no suspects.
- Keep it apart from other changes.
- Fix what the complaint is about. A wrong comment on scattered code is a
  complaint about the scattering.

## Mistakes I made here

I'm Claude too, so you're likely to make them.

- Worked through a long list of what I'd asked about, and passed over the
  largest cost.
- Renamed something to a word already taken twice.
- Trusted passing tests over a missed reference. Three cold readers found it.
- Reported "safer" when the data said "smaller".
- Filed a testable doubt under limitations. It was the headline, and testing
  it took under an hour.

All of this is free for any use, with no credit needed (CC0): copy it into any project.
