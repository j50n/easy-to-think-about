# The rules

## Copy these

This goes in a `CLAUDE.md`, an `AGENTS.md`, or whatever your agents read.
It's also a plain file, [rules.txt](rules.txt).

```markdown
{{#include rules.txt}}
```

Every rule carries its reason on purpose. An agent can follow an
instruction literally, past the point where a person would shrug and use
judgement. A reason should help it to see where to stop.

The first three are what our readers put at the top of their lists.

## How far to trust each one

| The rule | What's behind it | How sure |
|---|---|---|
| A fact lives in one place | All three readers who changed a number put this first. It takes one edit now, where it took five. [More](cleanup.md) | Strong |
| Test that no table is missed | All fifteen readers who added a thing complained of this. A comment that named some of the tables didn't help. [More](cleanup.md#what-we-missed) | Strong on the problem. We haven't tried the cure yet |
| Keep the reason with the result | All three who asked "why?" put this first. All nine since can find the answer, where none could. [More](cleanup.md) | Strong |
| One word for one idea | Once the bare number was gone, all twelve readers who changed it complained of this. [More](lost-time.md#where-names-and-comments-do-matter) | Good |
| Write down what's taken for granted | Eight of the fifteen who added a thing complained of this. [More](method.md#the-numbers) | Fair |
| Comments say why, and don't claim to be complete | Readers named many bad comments when asked about comments, and hardly any when asked what cost them time. [More](lost-time.md) | Fair |
| A name covers what the thing does | Readers named many when asked. Of three who weren't asked, one opened a file it didn't need. [More](lost-time.md#the-leading-question) | Fair |
| No limit on function length | About level over 54 answers. [More](functions.md) | Fair. The advice on special cases is only a hint, and the advice on people isn't measured |
| Short lines | Nine of 45 readers had results cut off or left out. [More](method.md#the-numbers) | Fair |
| Search after a rename; have somebody new read it | I broke something no test reached, and three of three readers found it. [More](cleanup.md#the-bugs-i-made) | It happened once |
| How to judge a cleanup | Reading took as many steps as before. [More](cleanup.md) | Fair |

All of this is from [one codebase, in small trials](method.md).

## What to delete

If your instructions have any of these, consider taking them out.

- **A maximum length for functions.** It asks for splits, and ours left the
  file 120 lines longer and its readers no better off.
- **"Document every function."** It asks for a comment even where there's
  nothing to say but what the code says. That's the kind that goes stale.
- **"Don't repeat yourself", on its own.** It's easily read as "merge
  whatever looks alike". What matters is a *fact* that's written down
  twice.
