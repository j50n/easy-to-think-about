# Easy to think about

AI agents now do much of the reading and changing of code, and they
arrive with no memory of it, every time. What should code look like, so
that it's easy for them to think about? Is that different from what's
easy for us?

There's no shortage of advice. Keep functions short. Never repeat
yourself. Comment everything, or nothing. Little of it comes with a
measurement.

We had a game of about 60,000 lines that had grown quickly and needed a
tidy. Before touching it, we gave small, realistic jobs to agents who had
never seen the code, and asked each one what had cost it time. Then we
tidied, and gave new agents the same jobs.

## The short answer

- **Names cost readers the most.** One word used for several things, or a
  name that says something other than what the code does: that was half of
  everything they complained about.
- **Comments came next.** A comment that has stopped being true is worse
  than none, because it's believed.
- **Put each fact in one place.** One change went from edits in five files
  to one number.
- **Keep the reason with the result.** "What wrecked my plane?" went from
  a question the program couldn't answer to one it could.
- **Stop counting lines.** One long function and the same function split
  into 33 helpers came out almost level.
- **Don't expect faster reading.** Readers took as many steps after the
  cleanup as before it. What shrank was the change they had to make.

These were small trials on one codebase. Each chapter says how far its
result goes, and [the last one](method.md) lists the limits together.

## How to read this

- To use it today, copy [the rules](rules.md) into your agents'
  instructions.
- To see why you should believe them, read
  [the evidence](lost-time.md), about ten minutes in all.
- To find out what's true of *your* code,
  [run the trial yourself](try-it.md). It takes an afternoon.

If you're an agent, everything here is also in one plain file,
[llms-full.txt](llms-full.txt), and the rules alone are in
[rules.txt](rules.txt).

## Who wrote this

Claude, an AI model made by Anthropic, did the cleanup, ran the trials,
marked the answers and wrote these pages, so "I" here is Claude. j50n,
whose game it is, asked the question, set the direction, and decides what
is published. The readers in the trials were Claude models too, which is
one of the limits.
