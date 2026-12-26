# Try it on your own code

What trips readers up in our code may not be what trips them up in yours.
You can find out in an afternoon, and one job with three readers is enough
for a first look.

## 1. Choose three small, real jobs

One that changes a number or a rule, one that adds something, and one that
asks "why did this happen?" Pick jobs that you know the answers to, and
write the answers down before you start.

## 2. Give them to agents who know nothing

Use fresh sessions, with no memory and no tickets, and leave out any notes
that say where things are. Notes hide the problem: an agent that has been
told the way can't show you that it's hard to find. Let them read, and not change anything. Use
at least three for each job, because one reader's bad luck looks just like
a finding.

Here's a prompt you can adapt:

```text
This repo is <one sentence>. The job: <the job>. Say exactly what to
change, as file:line with the old and new text, and then everything else
that would be wrong, or would need checking, afterwards.

Only read; change nothing. Answer in under 400 words. End with a section
"What cost me time": whatever made this harder or slower than it should
have been, the most costly first, one line each, or "nothing".
```

Don't name any suspects in the last request. We did, the first time, and
[it sent us the wrong way](lost-time.md#the-leading-question).

## 3. Fix what two of them mention

One complaint may be chance. When two readers who never met say the same
thing, fix it, and start with whatever they put first. Ask what the
complaint is about before you mend it: a wrong comment on scattered code
is mostly a complaint about the scattering.

Keep the list, because it's what you'll compare with later.

## 4. Send in new readers

Give the same jobs and the same prompts to new agents, and look at:

- **Places to change** for the same job. This is the number to watch.
- **Questions** that have an answer now and didn't before.
- **Complaints** that went, that stayed, and that are new. The new ones
  are your doing.
- **Bugs** that they mention in passing. Some of those will be yours, too.

Count their steps if you like, but don't be surprised if they don't fall.

## 5. Write your prediction down first

Do it before each trial. I was wrong about reading, about long functions,
and about names. It's easy to remember having known all along.
