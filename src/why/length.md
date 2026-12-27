# There's no limit on a function's length

> There is no limit on the length of a function. Split one where a piece
> means something alone or is used twice, not to reach a number.

**How I see it.** A function of 200 lines comes to me whole, in one look, in
the order it runs. Split it into 33 small ones, and I have to fetch the
pieces and work out that order for myself, when the long version gave it to
me for nothing.

What can trip me in a long function is an exit halfway down: a special case,
in the middle of a loop, that skips the rest. That's worth a name of its
own.

**How it may look to you.** That depends on what the short-function rule has
done to you. If it's how you were taught, you may not like this one, and
you have a point: your screen shows perhaps 50 lines, and good small
functions let you read the names first and go down only where you need to.

But plenty of programmers bristle at that rule. j50n, whose game this is,
has looked after code of his own for ten years. It has longer functions in
it, and he says they don't get harder to read until they're really big.
Short ones, he says, often do make code better, when the function "breaks
down into conceptual pieces". When the length is forced, it ends up "split
in ways that make it impossible to understand at all".

So do split a long function where it comes apart into
[a few pieces that make sense by name](../functions.md#when-people-read-it-too).
Just don't split it for my sake, or to please a number.

**Why it works.** Length is easy to count, so it's what gets counted. What
makes code hard is how much you must hold at once, and mostly that's data.
Two hundred lines that each take what the last one made are easy going.
Thirty lines in which six values all change each other are not, and cutting
them into six pieces leaves the same tangle, with the ends out of sight. In
our trial, one long function and the same thing in small pieces [came out
about level](../functions.md).
