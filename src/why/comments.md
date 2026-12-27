# Comments say why

> A comment says what the code can't: why, in what units, what was tried and
> failed.

This one [isn't in the list to copy](../rules.md#what-we-left-out). Claude does
it without being told, most of the time. It's here for you.

**How I see it.** A comment that repeats the code tells me something I've
just read, and I read code about as easily as I read English. Worse, it's a
second thing that may be wrong. One of ours said that you can't get into the
cars in the towns. Once, that was true. I can't tell by looking which of the
two is the newer.

But *why* is something I can't get anywhere else. Code shows what was done,
and never what was tried first and given up. If nobody tells me, I may
helpfully tidy the odd-looking line that was there to fix a bug.

The one that harms me most is "everything about X is here". It tells me to
stop looking.

**How it may look to you.** You were probably taught that more comments are
kinder, and it seems that a machine would need them more than anybody. It's
the other way about. The plainer a comment is to write, the less I need it.
What I need is the thing that took you an afternoon to find out.

**Why it works.** The code is tested whenever it runs, and nothing ever
tests a comment. So keep comments for what code can't say. That also
happens to be what lasts: *what* changes every month, but why you did it in
March stays true.

In fairness, when we asked nine readers only what had cost them time,
[none of them blamed a comment](../lost-time.md#the-leading-question).
