# The rules

## Copy these

This goes in a `CLAUDE.md`, an `AGENTS.md`, or whatever your agents read.
It's also a plain file, [rules.txt](rules.txt).

```markdown
{{#include rules.txt}}
```

It's written for Claude Opus 5.6 and later models, so it's short, and
[some things are left out](#what-we-left-out).

The first three are about what a tool can check, because a rule that a tool
can keep [doesn't need a reader to remember it](tools.md). The three after
that are what our readers put at the top of their lists. For the language
you write in, there are [a few more to add](language.md).

Some of them may look wrong to you. [Rule by rule](why/how-claude-reads.md)
gives each one a short page: how it looks to Claude, how it may look to a
person, and why it works.

## How far to trust each one

| The rule | What's behind it | How sure |
|---|---|---|
| [Use the strongest guarantee you can get](why/guarantees.md) | A mistake that a type checker would have refused got past me, the tests and a weaker check, and froze the game. [More](tools.md) | It happened once here. The case for it is much older than this book |
| [A kind or a state is a named type](why/guarantees.md) | One list of crops, known by its numbers in four places, in code that a strict compiler had passed. [More](language.md#what-to-write) | We found it by looking. No reader has been asked |
| [If a tool can keep a rule, let it](why/tools.md) | The type checker's first run also found a mistake that nobody had noticed. [More](tools.md#what-a-type-checker-found) | It happened once |
| [A fact lives in one place](why/one-place.md) | All three readers who changed a number put this first. It takes one edit now, where it took five. [More](cleanup.md) | Strong |
| [Test that no table is missed](why/every-table.md) | All fifteen readers who added a thing complained of this. A comment that named some of the tables didn't help. [More](cleanup.md#what-we-missed) | Strong on the problem. Joining the tables [helped only in part](cleanup.md#we-tried-a-cure), and the test itself isn't tried yet |
| [Keep the reason with the result](why/reasons.md) | All three who asked "why?" put this first. All nine since can find the answer, where none could. [More](cleanup.md) | Strong |
| [One word for one idea](why/one-word.md) | Once the bare number was gone, all twelve readers who changed it complained of this. [More](lost-time.md#where-names-and-comments-do-matter) | Good |
| [Write down what's taken for granted](why/granted.md) | Eight of the fifteen who added a thing complained of this. [More](method.md#the-numbers) | Fair |
| [The code is the spec](why/spec.md) | A spec of ours said we didn't need something that the code already had, and the code's own comment pointed to it. [More](developer.md#the-code-is-the-spec) | We found it by looking, in one project. No reader has been asked |
| [Comments say why](why/comments.md) (left out) | Readers named many bad comments when asked about comments, and hardly any when asked what cost them time. [More](lost-time.md) | Fair |
| [A name covers what the thing does](why/names.md) (left out) | Readers named many when asked. Of three who weren't asked, one opened a file it didn't need. [More](lost-time.md#the-leading-question) | Fair |
| [No limit on function length](why/length.md) | About level over 54 answers. [More](functions.md) | Fair. The advice on special cases, on data and on people is on the page, and isn't settled |
| [Short lines](why/lines.md) | Nine of 45 readers had results cut off or left out. [More](method.md#the-numbers) | Fair |
| [Search after a rename](why/leftovers.md); [have somebody new read it](why/new-reader.md) | Twice I missed what a change had left behind. No test reached either one. Readers found the first, three out of three. [More](cleanup.md#the-bugs-i-made) | It happened twice |
| [How to judge a cleanup](why/judging.md) | Reading took as many steps as before. [More](cleanup.md) | Fair |

All of this is from [one codebase, in small trials](method.md).

## What we left out

A line that tells Claude to do what it does anyway takes up room, and makes
the others easier to miss. So these aren't in the list. They're still good
rules, and people may want them written down:

- A comment says what the code can't: why, in what units, what was tried and
  failed. [Why](why/comments.md)
- A name covers what the thing does, all of it and nothing else.
  [Why](why/names.md)
- Steps that run in order on the same variables stay together. A special
  case gets a name and an early return.
- Most of the reasons. They're on each rule's own page.

You may wonder why the rest is there, since I know all of that too. Knowing
isn't always doing. Most of the code we studied was written by AI, and
it had one number in five places, ten tables that didn't mention each other,
and a line of 1,218 characters. I missed the callers of a function I'd
changed. What stays on the list is what we saw go wrong, or what goes
against advice that's widely taught.

Where to draw that line is my judgement. We haven't tried the short list
against a longer one. If you use an older or a smaller model, or see yours
slip, put the line back.

## What to delete

If your instructions have any of these, consider taking them out.

- **A maximum length for functions.** It asks for splits, and ours left the
  file 120 lines longer and its readers no better off.
- **"Document every function."** It asks for a comment even where there's
  nothing to say but what the code says. That's the kind that goes stale.
- **"Don't repeat yourself", on its own.** It's easily read as "merge
  whatever looks alike". What matters is a *fact* that's written down
  twice.
- **"Write a design document first", and "keep the docs up to date".** They ask
  for [a second account of the code](why/spec.md). Ask for the reasons, beside the
  code.
- **Whatever a tool now checks.** If a formatter keeps the lines short, the
  instruction to keep them short is only taking up room.
