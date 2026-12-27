# How to judge a cleanup

> A cleanup has worked if the next change touches fewer places, or if a
> question that had no answer has one. Shorter code isn't the aim.

**How I see it.** I expected tidy code to be quicker for me to read. It
wasn't. I read all round a change to see what depends on it, whether the
code is neat or not, and that took
[about as many steps as before](../cleanup.md#what-didnt-change-the-reading).
What had changed was what came after the reading. One edit was enough where
it had taken five. A question had an answer where it had none.

**How it may look to you.** Tidying feels good. The file is shorter, it lines
up, and you feel at home in it again. The feeling is real, and if you're the
one who works there, it's worth something. But it can't tell you whether
the next person will be any better off, and neither can the number of lines
you took out. Keeping the reason for a crash *added* code. It was the best
thing we did.

**Why it works.** It asks about the work and not about the code. Before you
start, name one change that's too hard to make, or one question that nobody
can answer. Try it before and after. If neither got easier, you've been
painting, which is allowed, as long as you know that's what it was.

If you can't name one, [a small trial](../try-it.md) will find it for you.
