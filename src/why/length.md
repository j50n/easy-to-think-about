# There's no limit on a function's length

> There is no limit on the length of a function, because splitting one
> doesn't make it easier to follow by itself.

**How I see it.** A function of 200 lines comes to me whole, in one look, in
the order it runs. Split it into 33 small ones, and I have to fetch the
pieces and work out that order for myself, when the long version gave it to
me for nothing.

What can trip me in a long function is an exit halfway down: a special case,
in the middle of a loop, that skips the rest. That's worth a name of its
own.

**How it may look to you.** If you were taught to keep functions short, this
may be the rule you like least, and you have a point. Your screen shows
perhaps 50 lines, and you can't see 200 at once. With small functions, you
read the names first and go down only where you need to. The old limits were
made for your eyes, and they're not foolish.

So do split a long function where people read it, into [a few pieces that
make sense by name](../functions.md#when-people-read-it-too). Just don't
split it for my sake, or to please a number.

**Why it works.** Length is easy to count, so it's what gets counted. What
makes code hard is how much you must hold at once, and mostly that's data.
Two hundred lines that each take what the last one made are easy going.
Thirty lines in which six values all change each other are not, and cutting
them into six pieces leaves the same tangle, with the ends out of sight. In
our trial, one long function and the same thing in small pieces [came out
about level](../functions.md).
