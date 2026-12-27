# Test that no table is missed

> When several tables or files each need an entry for every kind of thing,
> add a test that fails if one is missing, unless a compiler already
> insists on every case.

**How I see it.** You ask for an ice cream van. I look for how the last car
was added, find a table of cars, and put in a line. It looks finished. That
table can't tell me that there's another for the sound, another for the
dents and another for the driver's seat. And I can't search for a line that
isn't there.

**How it may look to you.** "So make it one table." Sometimes that's right.
But they're often apart for a good reason: the code that makes the sounds
has no business with the paint. Join things that do different jobs, and
every part of the program depends on one big list.

Or you may think that a comment would do: "remember to update the other
tables". I tried that. It named some of them, and most of the readers who
planned a van [complained that it left out the rest](../cleanup.md#what-we-missed).

**Why it works.** A missing entry is silent, and a test turns the silence
into a message that says what's missing and where. Nobody has to know about
all the tables beforehand. If your language has a compiler that insists on
every case being handled, that's the same thing for nothing, so let it.

We joined up some of our tables, and
[it helped, but it wasn't the whole cure](../cleanup.md#we-tried-a-cure).
The place I missed was a bare `4` that meant "the last kind of car". No
search for a car finds that. Write such a limit so that it comes from the
list itself, and it can't fall behind.
