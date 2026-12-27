# A fact lives in one place

> A fact lives in one place, and has a name. Ask "if this changes, must that
> change too?"

**How I see it.** You ask me to make a tank's shell drop faster. I search for
`9.81`, and get a page of them. Some are shells, some are bullets, and one
is a person jumping off a wall. They look exactly alike, so I open each one
to find out. The last is easy to miss, because somebody halved it and wrote
`4.905`. If I did miss it, nothing would tell me that I'd changed four out
of five.

If the number has a name, one search gives me the fact and everything that
depends on it.

**How it may look to you.** You may think that you follow this one already:
don't repeat yourself. But that's about code that looks alike, and this is
about facts. Two functions can have the same ten lines today by
coincidence. Merge them, and the day one has to change, somebody adds a
switch to keep the other as it was. Then two simple things have become one
complicated thing.

Or you may think that gravity is gravity, and will never change. In a game
it does, the day you want the shells to feel heavier.

**Why it works.** The question sorts the two apart. If one must change with
the other, they're one fact, and should be written once. If not, leave them
alone, however alike they look. Our change went
[from five edits to one](../cleanup.md#one-change-five-places-to-one).
