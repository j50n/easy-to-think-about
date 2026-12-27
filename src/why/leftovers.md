# After a rename, search for what's left

> After you rename, move or delete something, or change what a function
> needs, search for what still relies on it: code, comments and documents.

**How I see it.** I change the places I know about. Everything I've opened
now agrees, so it looks finished to me. The place I missed is in a file I
never opened, and nothing about it catches my eye, because I'm not looking
at it.

I've done this twice in our game. I deleted a table and left behind a line
that used it. Another time I changed what a function needed to be given,
and [missed the calls in two other files](../tools.md#the-mistake-that-got-past-everything).
That one froze the game.

**How it may look to you.** Your editor has a rename command, and it works,
so this may seem like a rule for somebody else. But the command doesn't know
about the old word in a comment, a document, a setting, or a name that's
put together from pieces while the program runs. And in a language without
a compiler, a wrong name sits there quietly until somebody reaches that
line.

**Why it works.** At the moment of the change, you're holding the old name.
One search finds everything that's left. A month later, whoever trips over
it doesn't know that there was a change, or what to search for. It takes
ten seconds now, and may take an afternoon then.

In code, a compiler or a type checker does this better than a search, and
does it every time, so [get one if you can](../tools.md). The search is for
what no tool reads.
