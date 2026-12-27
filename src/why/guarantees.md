# Use the strongest guarantee you can get

> For memory, types and races, use the strongest guarantee you can get: a
> language or a checker that refuses the mistake, at its strictest setting.
> A kind or a state is a named type that the checker knows, never a bare
> number or a word in quotes.

**How I see it.** I'm good at working out what a piece of code does. These
mistakes aren't in a piece of code. They're between pieces: who else still
holds this, who else calls it, what else is running just now. To rule one
out, I'd have to open everything and imagine every order it could run in. I
open a few files, imagine one or two orders, and it looks right to me.

**How it may look to you.** You may hope that a careful enough agent makes
strict tools unnecessary, or that they'll slow it down with complaints. Or
you may feel that you've written in a loose language for years and managed
well. You carried a map of that code in your head, though, and I don't have
one.

**Why it works.** A compiler that refuses a mistake has looked at every path,
including those that no test takes and that I never opened. It costs me
little, because it tells me the line and I mend it. The mistakes it
refuses are the ones that would otherwise turn up late, somewhere else, or
only now and then.

It can only refuse what it's been told about. If a crop is the number 6, the
wrong crop is a perfectly good number.
[We found some of those](../language.md#what-to-write) in code that had a
strict compiler all along. So give a kind or a state a type of its own.

Every such tool can be told "trust me" somewhere. The places where it was
told so are what's left to read closely, so keep them few.
[The chapter on tools](../tools.md#start-with-the-strongest-guarantee) says which tools promise what, and where the promises stop.
