# What we'd like to know next

This book is meant to change. The rules are our best reading of a few small
trials, and better trials should be able to overturn them. It has happened
once already, [before the first version was out](lost-time.md#the-leading-question).
When a rule changes, the history below says why.

## Open questions

- **What's the best cure for scattered tables?** We've joined some of them,
  and [the complaint is still first on every list](cleanup.md#we-tried-a-cure).
  Next we'll try to have the compiler, or a test, name every place that's
  missing an entry, and then ask new readers again.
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
- **How much does a strict checker help an agent?** We added one after
  [a mistake that it would have caught](tools.md). The fair test is the same
  job with the checker and without it, counting the mistakes that are left
  and what it cost to mend the rest. We'd also like to know whether "search
  for every caller", as a rule, does as well.
- **What do types do for an agent's thinking, with no checker to help?** One
  file in three versions that differ in nothing else: plain JavaScript, the
  same with every type an `any`, and the same typed properly. New readers each
  make one change, at a place where two files have to agree, and can't run a
  compiler. Afterwards we put the types back and count what's wrong, and how
  much each had to read. Our bet, made before the trial: `any` does worst,
  because it looks safe; proper types do best; and most of the difference is
  in the reading, not in the mistakes.
- **What share of an agent's mistakes are about types?** [A first look](tools.md#what-types-would-have-stopped)
  through the history of our game's page, some 600 changes, turned up five that
  proper types would have refused. Each was two pieces of code disagreeing about what
  passed between them, and most of them stopped the game. That was a quick
  search, so there may be more. The fair count takes every fix, and has two
  readers say by themselves whether a type would have refused the mistake,
  could have with a better one, or had nothing to do with it. (What a compiler
  can prove about races between threads is another question, and not in this.)
- **Are an agent's mistakes a matter of locality?** People tend to assume that
  an agent slips as a tired person does, at some rate for every hundred lines,
  only a lower one. We don't think so. The developer's claim, from watching: the
  more local a problem is, the less likely there's an error in it, and with the
  whole picture and the right intention there's hardly ever one. What goes wrong is
  what the agent wasn't looking at: the other side of [a join](tools.md#what-a-join-is), half of what was
  wanted, or what a real person's hands would do. We'll sort every fix in our
  history by where its cause lay. One thing to watch for: history holds only what got
  past the tests and the reviews, and those are at their best with what's
  local. So it can't tell "seldom made" from "always caught". First drafts
  can. If the claim holds, reading an agent's code line by line looks where
  the mistakes aren't, and the better question is what it didn't know.
- **Is the short list as good as a long one?** We took out what Claude
  [does without being told](rules.md#what-we-left-out). That was a judgement,
  and a trial of both would settle it.
- **Which year's language does a model write, if you don't say?** Swift has
  had several eras, and so have JavaScript, Python and C#. We'd give the same
  small jobs to agents told nothing, told only the version, and given
  [our short rules](swift.md), and count the older habits in each.
- **Is Swift easier to think about than Rust, and do its several styles
  help?** [We think so](swift.md#is-it-easier-to-think-about), and have
  nothing to show for it yet. We'd write one small piece of the game with
  plain values, with classes and with a mix, and once more in Rust, and give
  each to new readers with the same questions.
- **Do rules for a language change what a model writes?** [Ours](language.md)
  are short, and we think they matter a lot. The first thing to count would
  be how many ways round the checker turn up with them and without.
- **Does a spec help an agent, or hurt?** [We dropped ours](developer.md#the-code-is-the-spec)
  and don't miss it. The fair test is the same job with the code alone, with the
  code and a spec that's right, and with the code and a spec that's a month old.
  Our guess is that the first two come out level.
- **Does it hold on other code?** Ours is one game, written mostly by AI.

If you [run the trial](try-it.md) on yours, we'd like to hear what you
find, above all where it disagrees with us. Open an issue on
[the book's repository](https://github.com/j50n/easy-to-think-about/issues).

## History

- **December 2026.** First version, from 126 readers: 27 with the leading
  question, 45 with the plain one, and 54 on long and short functions.
- **December 2026.** Added: how to break up a long function for people, and
  a page for each rule.
- **December 2026.** Added: [when a rule is a missing tool](tools.md), and two
  rules at the top of the list to go with it.
- **December 2026.** The rules are shorter: written for Opus 5.6 and later,
  without what such a model does anyway.
- **December 2026.** Ten more readers, on a cure for scattered tables. It
  helped in part, and they found a bug of mine.
- **December 2026.** Added: [our rules for Swift](swift.md), as an appendix.
- **December 2026.** Added: [rules for the language you write in](language.md),
  and [ours for JavaScript](typescript.md). One new rule on the list: a kind
  or a state is a named type.
- **December 2026.** Added: [the developer's side](developer.md), and two rules
  to go with it: the code is the spec, and documents for people may be wrong.
- **December 2026.** Added: [Good company](good-company.md), one evening's work
  from the agent's side.
- **December 2026.** Added: [taking a big program apart](splitting.md), as work
  in progress: the first feature of our game to stand on its own.
- **January 2027.** Added: [what types would have stopped](tools.md#what-types-would-have-stopped),
  from the history of our game, [what a join is](tools.md#what-a-join-is), and
  three open questions that come of it.
