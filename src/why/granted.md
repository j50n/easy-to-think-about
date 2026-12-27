# Write down what the code takes for granted

> Write down what the code takes for granted, such as "these never stop",
> beside the code that relies on it.

**How I see it.** I can read what code does. What it *relies on* often isn't
there to read. The cars in our towns never stop, and the code around them
was written knowing that. No line said so. To be sure that something never
happens, I have to read everything that might make it happen.

If I don't, I may build you an ice cream van that pulls up to sell ices, in
the middle of traffic that has no idea what a stopped car is.

**How it may look to you.** It doesn't look like anything, and that's the
difficulty. You decided it, or you've known it for so long that it no
longer feels like a fact about the code. It's just how things are. The
people who could write it down are the last to notice that nobody has.

A good way to catch one is to listen to yourself answer a question. If you
begin with "oh, but those never...", that's the sentence to write down.

**Why it works.** One sentence replaces reading a whole file. Put it beside
the code that relies on it, where somebody about to break it will be
looking. Better still, have the program [check it as it runs](../tools.md#which-rules-a-tool-can-keep),
and then it can't go out of date. [Eight of the fifteen readers](../method.md#the-numbers)
who planned a van complained of something like this without being asked.
