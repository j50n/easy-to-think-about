# The rules

## Copy these

This goes in a `CLAUDE.md`, an `AGENTS.md`, or whatever your agents read.
It's also a plain file, [rules.txt](rules.txt).

```markdown
{{#include rules.txt}}
```

Every rule carries its reason on purpose. An agent follows an instruction
literally, past the point where a person would shrug and use judgement. A
reason tells it where to stop.

They're in order: what cost our readers most comes first.

## How far to trust each one

| The rule | What's behind it | How sure |
|---|---|---|
| A fact lives in one place | First on the list of all three readers who changed a number. One edit now, where it took five. [More](cleanup.md) | Strong |
| Bring together what must agree | On the list of all fifteen who added a thing. A comment that named some of the places didn't help. [More](cleanup.md#what-we-missed) | Strong on the cost. We haven't tried the cure yet |
| Keep the reason with the result | First on the list of all three who asked "why?" All nine can now find the answer, where none could. [More](cleanup.md) | Strong |
| One word for one idea | Once the bare number was gone, all twelve who changed it raised this next. [More](lost-time.md#where-names-and-comments-do-matter) | Good |
| Write down what's taken for granted | Eight of the fifteen who added a thing. [More](method.md#the-numbers) | Fair |
| Comments say why | Readers named many bad comments when asked about comments, and hardly any when asked what cost them time. [More](lost-time.md) | Fair |
| A name covers what the thing does | Readers named many when asked, and one in three wasted a step on one. [More](lost-time.md#the-leading-question) | Fair |
| No limit on function length | About level over 54 answers. [More](functions.md) | Good against a limit. The advice on special cases is a lean |
| Short lines | Nine of 45 readers had results cut off or left out. [More](method.md#the-numbers) | Fair |
| Search after a rename; have somebody new read it | I broke something no test reached, and three of three readers found it. [More](cleanup.md#the-bugs-i-made) | It happened once |
| How to judge a cleanup | Reading took as many steps as before. [More](cleanup.md) | Good |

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
