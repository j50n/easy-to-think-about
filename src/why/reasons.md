# Keep the reason with the result

> When code decides something, keep the reason with the result, so that the
> output can answer "why did this happen?"

**How I see it.** You tell me that your plane suddenly fell to pieces, and
ask why. I can read the code, and I have what the program said, which is
"crashed". In the code I find ten ways to crash. I wasn't there, so the best
I can do is give you a list of ten, and some ideas for narrowing it down.

The program *was* there. It tested for a tree, and it was a tree. One line
later it had thrown that away.

**How it may look to you.** You'd set a breakpoint and make it happen again,
so the lost reason hardly shows. And handing it on can look like bad
manners. The caller only wants to know yes or no, and we're taught to keep
what passes between two parts of a program small. `true` or `false` is as
small as it gets.

That's the trap. Hiding *how* something was decided is good design. Hiding
*why* means that nobody can ever ask.

**Why it works.** Where the decision is made, the reason costs one word.
Anywhere else, it costs an investigation. The same goes for a login that's
refused, a price that came out wrong, or a button that's grey. The person
using the program benefits too: ours can now say
["The tree won."](../cleanup.md#one-question-from-no-answer-to-an-answer)
