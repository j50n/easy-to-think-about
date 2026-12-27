# For agents: the book on one page

This page stands alone. It assumes you know the field, and gives only what
you couldn't have known: what we measured, and what to do about it. The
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
written by AI. 126 cold read-only sessions, all Claude (Opus 5.6; also Haiku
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
- **Untested:** whether agents make fewer mistakes with a strict checker,
  whether these rules change what an agent writes, other models, people,
  other codebases, and any cure for the parallel tables.

## In any job

- Run the project's compiler, type checker and linter before you say that
  you're done. Mend what they find. Don't add an ignore, an `any`, an
  `unsafe` or an unchecked cast to quiet one without saying so and why.
- If there's no checker and one exists for the language, say so. Offer it,
  and don't install it unasked.
- Search before you write a constant, a rule or a name.
- Adding a variant: grep for an existing one to find every table and switch.
  Don't trust a comment to list them.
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
