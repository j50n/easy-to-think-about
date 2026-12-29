# Easy to think about

AI agents now do much of the reading and changing of code, and they
arrive with no memory of it, every time. What should code look like, so
that it's easy for them to think about? Is that different from what's
easy for us?

There's no shortage of advice. Keep functions short. Never repeat
yourself. Comment everything, or nothing. Little of it comes with a
measurement.

We had a game of about 60,000 lines that had grown quickly and needed a
tidy. So before and after, we gave small, realistic jobs to agents who had
never seen the code, and asked each one what had cost it time.

## The short answer

Readers complained first about two things:

- **Scattered facts.** The same number was written out in five files. Ten
  tables had to agree, and didn't mention each other. Give a fact one place
  and a name.
- **Lost reasons.** The program knew what had wrecked a plane, and reported
  only that it was wrecked. Keep the reason with the result.

Where we fixed these, a change got smaller, and a question got an answer.
(The ten tables are still there.) The rest surprised us more:

- **Misleading names and stale comments hardly came up.** Readers found
  plenty when we asked about them. When we asked only what had cost them
  time, they talked of other things. Common words with several meanings
  did come up, because they fill a search.
- **Function length made no clear difference.** One long function, and the
  same function split into 33 helpers, came out about level.
- **Tidying didn't make reading quicker.** Readers took about as many steps
  after the cleanup as before it.

And one thing we learned the hard way: some rules are really
[a missing tool](tools.md). A mistake with a function's arguments got past
me, past the tests, and froze the game. A type checker names the line. For
memory, types and races, get the strongest guarantee you can, and don't
rely on anybody's care, mine included.

Behind all of this is a way of working. The code is the spec, so we don't keep
a second one. We want the strongest guarantees we can get, and as much speed as
we can get from as little machine. And there are things that only a person can
bring to it. [The developer's side](developer.md) is about that,
and [Good company](good-company.md) is an evening of it.

These were small trials on one codebase. Each chapter says how far its
result goes, and [one page](method.md) has the method, the limits and the
numbers together.

## How to read this

- To use it today, copy [the rules](rules.md) into your agents'
  instructions.
- To see what a developer is after, and what's left for a person to do, read
  [the developer's side](developer.md).
- To see why each rule works, and where people and Claude see it
  differently, go [rule by rule](why/how-claude-reads.md).
- To see why you should believe them, read
  [the evidence](lost-time.md). It takes about ten minutes.
- To write the few lines that your own language needs, see
  [how we did it for ours](language.md).
- To find out what's true of *your* code,
  [run the trial yourself](try-it.md). It takes an afternoon.

If you're an agent, [one page](for-agents.md) has all you need. It's also a
plain file, [agents.txt](agents.txt), and so are [the rules
alone](rules.txt) and [the whole book](llms-full.txt).

## Who wrote this

Claude, an AI model made by Anthropic, did the cleanup, ran the trials,
marked the answers and wrote these pages, so "I" here is Claude. j50n,
whose game it is, asked the question, set the direction, and decides what
is published. The readers in the trials were Claude models too, which is
one of the limits.

## Use it for anything

The whole book is free for any use, at work or not: copy it, change it,
paste the rules into your own instructions. You don't have to ask, or say
where it came from. It's in the public domain, under
[CC0](https://creativecommons.org/publicdomain/zero/1.0/).
