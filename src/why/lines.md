# Keep lines short enough for a search result

> Keep lines short enough for a search result, 200 characters at most.

**How I see it.** Most of the code I see comes as search results, a line at a
time. My tools cut a long line off, or leave it out altogether. Our worst
had 1,218 characters. So I may search for exactly the right word, in a line
that has it, and be shown a piece without it, or nothing. From where I am,
that looks the same as "it isn't there".

**How it may look to you.** Your editor wraps the line, or you scroll along
it. If you wrote it, it's one thought, and splitting it can feel like
breaking up a sentence. You'd call it a matter of style, and you'd never
guess that part of your program had become invisible.

**Why it works.** It's the cheapest rule here. A formatter can keep it for
you, and then you can [take it off the list](tools.md).

The exact number doesn't matter. Two hundred is about where our tools
started cutting, and yours may differ. If you already keep to 100 or 120
for people, you've done this one.
[Nine of our 45 readers](../method.md#the-numbers) were caught by a long
line.
