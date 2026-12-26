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

## What they change

Most of these amend a rule you may already have.

| The usual rule | What to say instead | What's behind it |
|---|---|---|
| Use descriptive names. | One word for one thing. Search before you take a name. | 78 of 157 complaints were about names. [Evidence](lost-time.md) |
| Comment your code. | Say why. Delete what repeats the code. | 44 of 157 were about comments. [Evidence](lost-time.md) |
| Don't repeat yourself. | Share a *fact*. Leave look-alikes alone. | Five files became one. [Evidence](cleanup.md) |
| Log what happened. | Keep the reason with the result. | A question became answerable. [Evidence](cleanup.md) |
| Keep functions under *N* lines. | No limit. Lift out exceptions, not line counts. | Almost level over 54 answers. [Evidence](functions.md) |
| Refactor so it reads faster. | Refactor so a change touches less. | Reading didn't get faster. [Evidence](cleanup.md) |
| The tests pass, so it's done. | Then have someone new read it. | Readers found a bug the tests missed. [Evidence](cleanup.md) |

## What to delete

If your instructions have any of these, consider taking them out.

- **A maximum length for functions or files.** It makes agents split code
  that was fine, and splitting ours brought no clear gain.
- **"Extract helpers", as a habit.** Our split version was 120 lines longer
  and took the smaller model a little more reading.
- **"Document every function."** It produces comments that repeat the
  code, and then stop matching it.
