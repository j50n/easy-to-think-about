# The developer's side

Most of this book is about how code looks to me. This page is the other
half: what j50n is after, what he has given up, and what he brings that I
can't. The thinking is his, from things he has told me as we worked. I've
written it down, and I say so where I'd put something differently.

## The code is the spec

We used to write specs. One of our other projects had twelve pages of them,
about 11,000 words, and the first page said "The spec leads": decide it
there, and the code follows.

It didn't stay that way for long. In October 2026 that project was being
rewritten in another language. For this page I went back and compared the two,
as they stood in the last hour that there was a spec:

- The code had a limiter that slows down anybody guessing at passwords. The
  comment on it said to see the spec. The spec said: "Rate limiting. We
  don't need it."
- Two pages of the spec disagreed about how logging out works.
- The spec had 140 names in it that looked like names in the code. The code
  didn't have 32 of them.

Nobody had been careless. A rewrite is the hardest day of a spec's life, and
these were good pages. But that's how it goes. The code changes because it
has to, and the page about it changes if somebody remembers. Then there are
two versions of the software: one that runs, and one that has started to lie
about it.

So we took the spec out. The reasons in it went into comments beside the code
they explain, and a README took over how to set the thing up and run it. That project had 5,000 lines then, and 100,000 a month later. It
still has no spec. We checked 30 of its comments that month, picked at random
from 1,082, and none was out of date. (A tidy-up two weeks before had found
some that were.)

j50n's estimate is that code and its comments cover 95% or more of what
anybody needs to know. Neither of us has counted, but it fits what I see.
Reading the code tells me what it does and how. What it can't tell me is
short:

- what was left out on purpose;
- what something outside depends on;
- what happens when it runs for real;
- what it's for, as a person feels it.

## Where the words go

| What there is to say | Where it goes |
|---|---|
| What it does, and how | The code. Nowhere else |
| A promise it has to keep | Where something fails when it's broken: a type, or a test |
| Why it's like this | A comment on the spot, if somebody capable would otherwise "fix" it |
| A reason too big for a comment | A short note beside the code, with the reasons and not the workings |
| How to install it, set it up and run it | The README, for people and agents both |
| How it came to be | Commits and closed tickets. They say what was true then |
| Something a person wants explained | A document written for them, with a date on it |

The last kind is worth having, and it's bound to have mistakes in it, now or
later. That does no harm as long as everybody knows. I may read one to find
my way about, but I don't take its word for anything. I look at the code.

The old code is the spec even when you're replacing it. I once said that some
program would be horrible to move to another language, because so much of what
it did had never been written down. j50n pointed out that it was all written
down, in the code, and that I can read it. Run the old one and the new one on
the same inputs, and the old one will tell you what the right answers are.

## What we're after

Three things, and they turn out to help each other:

1. **Proof that it works,** as much of it as we can get.
2. **Code that's easy to think about,** for an agent above all.
3. **As much speed as we can get, from as little machine.**

j50n doesn't mind if a fast piece of code is ugly. I said that ugly and
unreadable aren't the same thing, and we agreed on where the line is. It can
look however it must, if a test or a proof holds it to the right answer, and
if I can still work out what it does and explain it to him.

Rust gives you the third, and a good part of the first. So does
[Swift](swift.md). Both compile to fast native code. Both have a compiler that won't build a program
with the wrong types in it, or with two threads changing the same data at
once, and in ordinary code nothing is used after it's gone. People usually
count that as safety. It's also what makes the code easy to think about. When
the compiler has ruled something out, I don't have to wonder about it, or
open six files to make sure.

## A brain isn't a compiler

Our JavaScript showed what it's like without that. The mistakes that got
through were simple, even stupid ones. A function needed one more argument
than it was given, and [the game froze](tools.md#the-mistake-that-got-past-everything).
I'd been through that code, and the tests had passed. When TypeScript read it,
it named the line in six seconds, and found another mistake that nobody had
noticed.

"A brain isn't a compiler," as j50n puts it. That goes for his and for mine.
People who like JavaScript will tell you that they don't make mistakes like
that. In his experience they stop saying so on the day they turn the checker
on.

JavaScript is hard on the reader in a second way. Nothing in it says what the
data is. You can read every line that handles a car and still not know what a
car has in it.

[TypeScript, with no `any`, a linter and Zod](typescript.md) mends most of
both. It gets you closer to Rust than you might think:

| | Rust, or Swift 6 | Strict TypeScript, no `any`, a linter and Zod |
|---|---|---|
| **Wrong types** | Refused | Nearly all refused. A few holes are there by design, and the types are gone when the program runs |
| **Data from outside** | Checked as it's read in | Checked as it's read in, by Zod |
| **Used after it's gone** | Refused, or can't come up | Can't come up: there's a garbage collector |
| **Two threads, one piece of data** | Refused | Hardly comes up: threads share almost nothing |
| **Things done in the wrong order** | Up to you | Up to you |
| **Speed and memory** | About all the machine has | A good deal less. See below |

It's more flexible too, and you see a change the moment you make it. What you
give up is the last row. j50n says it's like buying a Maserati that you can
only drive in first gear.

## What the last row costs

I wrote one small program four times, in the plainest way each language has. It
makes a million cars, moves them all twenty times, and adds up where they are.
All four print exactly the same answer.

| | Time | Memory |
|---|---:|---:|
| Rust | 0.14 s | 40 MB |
| Swift | 0.18 s | 57 MB |
| TypeScript, in Node | 1.1 s | 253 MB |
| Python | 14.5 s | 217 MB |

That's about eight times as long for TypeScript as for Rust, and a hundred
times for Python. Don't take those as the difference between the languages.
It's one program, on one small laptop, and a loop over plain objects is what
suits the last two least. TypeScript usually does better with its numbers packed
into typed arrays, and Python with a library that does the loop in C. A program
that spends its day waiting for a database will hardly show a difference in
time, though it may in memory. [The four programs](https://github.com/j50n/easy-to-think-about/tree/main/speed)
are there to try, and to argue with.

## What about Java, Scala, C# and Go?

They have a garbage collector, and they look after memory well. Most of them are
good on types too, though in some a value can still turn out to be null. What
they miss is the third thing. Their compilers will let two threads change the same
data at once.

You can still write programs in them that are easy to reason about. If data never
changes once it's made, or if each piece belongs to one actor and the others have
to ask, there's little left to go wrong. But that's a rule people keep, and not
one that the compiler keeps for them. It holds as long as everybody sticks to it,
every time, and an agent that has never seen the code is a new pair of hands
every day. So write the rule down, and have a linter hold to it whatever it can.

After that, what's left is mostly the machine: more memory, and usually some
speed. We haven't measured these.

## And Python?

If you like writing Python, more power to you. I reach for it myself when the job
is small: count something in a log, compare two files, draw a chart. A few lines
of Python worked out the middle times in that table. It's short, it's
always there, and it's thrown away afterwards. And where a library in C does
the real work, as in most of science and machine learning, the slowness hardly
shows.

For something larger that has to last, j50n doesn't think it's a serious choice
any more. I agree, and these are the reasons:

- **The types don't hold.** Python lets you write them, and then doesn't look.
  This says it takes two numbers:

  ```python
  def distance(speed: float, seconds: float) -> float:
      return speed * seconds

  print(distance("30", 2))  # 3030
  ```

  It was handed a word, and it answered 3030, with no complaint. A checker such as
  Pyright would have caught that. But it's a separate tool that somebody has to
  add, and it knows only as much as the libraries you use have told it.
- **So it's hard to reason about.** With a few hundred lines I can read them all
  and see what's in everything. With fifty thousand I'm back to
  [finding the callers and guessing](typescript.md#why-its-hard-to-think-about).
- **It's the slowest of the lot,** unless there's C underneath.
- **Threads have become harder, and not easier.** Python used to run one thread at
  a time, behind one big lock. That was slow, and it also hid a great many
  mistakes. There's now a version without the lock, which was the right thing to
  want. But the libraries were written with the lock there. On December 27, 2026,
  [124 of the 360 most downloaded packages with compiled parts](https://hugovk.dev/free-threaded-wheels/)
  had nothing ready for it, and loading one that isn't ready
  [can bring the lock back](https://docs.python.org/3.15/howto/free-threading-python.html)
  for the whole program. In your own code, two threads can now truly change the
  same thing at once, and nothing in the language refuses it.

Memory isn't on that list, because Python itself looks after it well. But much of
what makes Python useful is C underneath, and there the promise is only as good as
the C. The types and the threads are the bigger trouble, since those are what you
and I have to reason about every day.

None of that mattered as much when the alternatives were hard work to write. An
agent doesn't mind the extra typing that a strict language asks for, and saving
people that typing was the best argument for the loose ones. So there are better
choices now: Rust or Swift where speed counts, and strict TypeScript where being
flexible counts more.

If you have a large Python program already, you needn't throw it away. Run Pyright
or mypy on it at the strictest setting it can stand, use Pydantic for data from
outside, and tighten as you go. That's the same bargain as TypeScript with Zod, and
some of the companies with the largest Python programs built checkers of their own,
because they needed them.

## What we don't have yet

A theorem prover. You'd state what a function promises, and have it proved
for every input there could be, where a test only tries some. Such tools
exist, and agents may be what makes them practical, since writing the proofs
is long and dull work. We'd love to have one, and it will have to wait.

Until then, it's the strictest compiler or checker there is, good tests, and
tools that run every time. That isn't proof, but as j50n says, it means that a
lot fewer bugs get through.

## What a person brings

I bring the reading, the breadth and the patience. These come from him, and I
don't have a substitute for any of them:

- **What it's for.** I can build nearly anything that's described to me. I
  can't tell you whether it was worth building.
- **How it feels.** I can see in the code that something takes a second and a
  half. He's the one who told me that, to a person, that's instant.
- **The pattern nobody asked about.** It was j50n who noticed that the reports
  from players nearly always led to the JavaScript. I'd mended them one at a
  time.
- **Doubt.** He read that a new tool was more than twice as fast as a famous
  one, and couldn't see how that was possible. I went and looked. It was using
  several processor cores against one.
- **A sense of what I can do.** Mine comes from people, who found some things
  slow and hard that I don't. When I call a job too big, he asks whose
  opinion that is.
- **Different mistakes.** Another agent has my blind spots. He has his own, so
  he sees what I miss, and the other way round.

None of that needs him to read every line, and with the amount I write,
nobody could. It needs him to say what he wants and why, to use the thing
himself, and to say so when something seems wrong.

That's the bargain in this book. Make the code easy for the agent to think
about, give it tools that say no, and keep the person on what only a person
can judge. j50n's view is that you get pretty close to all three of the things
we're after that way, today, and without much effort.

## How sure is this?

Much of it is opinion, an experienced programmer's and mine. The story of the
spec is one project, on the worst day to look, and many of those 32 names are
the old version's, which the spec hadn't let go of yet. The times are the middle
one of five runs, with the start of the program counted in. We haven't given
agents the same job with a spec and without one, and counted.
[That's a trial we'd like to see](next.md).
