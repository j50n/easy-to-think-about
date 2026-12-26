# What the cleanup bought

The complaints from the leading question were the to-do list. I went
through them, changed 49 files, and gave new readers the same three jobs.
Later, new readers did the same jobs again with the plain question, on
the code from before and the code from after. In all, six readers did each
job before the cleanup, and nine after it.

Apart from some of its messages, the game does exactly what it did before.
About fifty automatic checks came out identical, to the last bit.

## One change: five places to one

Gravity's pull on a tank shell was written out wherever somebody had
needed it: in the shell's flight, in the computer tanks' aim, in the
airfield gun's aim, in the page's aiming help, and in the tests. One of
the five was in disguise:

```swift
// The airfield gun's aim. This is gravity, halved.
Vec(0, 4.905 * t * t, 0)
```

Search for `9.81` and you miss it. Now there's one number that all five
read. The aiming formula that was in three of them is written once, beside
it.

```swift
static let speed = 365.0, falls = 9.81, life = 8.0
```

"Make the shell drop faster" went from edits in five files to one edit of
one number. All nine new readers gave exactly that answer. The copied
number had been first on every list of costs, and it was gone.

**A caution.** The readers before the cleanup found all five places too.
So the change became smaller, and we can't say that it became safer. Fewer
places should mean fewer chances to miss one, but in this trial nobody
missed one.

## One question: from no answer to an answer

"What wrecked my plane?" The engine knew. It tested for ground, water,
trees, trains and more, one after another, and then it passed on only that
there had been a crash.

Before, all six readers said that nothing in the game's output named the
cause. They suggested ways to narrow it down from a recording, and
admitted that several causes would look the same.

The fix was a list of causes, with the cause carried along in the event.
After, all nine could say where to find it. Players got something as well,
because the game can now tell you: "The tree won."

I'd look for this first in other code. A program often knows exactly why
it did something, and throws the reason away one line later.

## What didn't change: the reading

I expected the cleanup to make the jobs quicker to read into. It didn't.

| Job | Steps before | Steps after |
|---|---:|---:|
| Change a number | 22 | 27 |
| Add a thing | 44 | 40 |
| Explain something | 35 | 35 |

A step is one search or one look at a file, averaged over the
readers. They differed from each other by more than these averages do, so
take this as "no change that we could see".

A careful agent reads all round a change to see what depends on it,
however tidy the code is. The gain comes when it has finished reading and
has to act.

## What we missed

The leading question gave us a long list, and we worked through it. It
didn't make plain what cost the most, and for one of the three jobs we
walked straight past it. To add a kind of car, you have to find ten
tables. That was in the first lists too, but as a complaint about a
comment: "What there is to know of each make", when seven other files had
tables of their own.

So I mended the comment. It now names some of the other tables. In the
last rounds, all twelve readers who planned the van still had the tables
on their lists, and ten put them first. Nine added that the comment names
only some of them. The comment had never been the problem.

## The bugs I made

**A name.** I called the shell's gravity `falls`, and the next three
readers objected, because `falls` was already a bullet's drop and a
walking person's falling speed. I'd broken a rule about names while
tidying names. That's why the rule says to search first.

**A crash.** I removed a table called `DRIVES` and missed one place that
used it, in a branch that ran only when a town driver spoke near you. It
would have thrown an error in the middle of the game. Every test passed.
All three readers who were planning the ice cream van came across that
line, and all three reported it, though nobody had asked them about bugs.

JavaScript has no compiler to catch that, so a check for undefined names
now runs before every release. The order of work I'd recommend is to tidy,
to test, and then to have somebody new read it.

## And the build: look before you split

A full test build took 275 seconds, and the usual advice is to split a big
module into smaller ones. Timing it first changed the question. The
engine was under half of the wait, and everything that uses the engine has
to be built again whenever it changes, so splitting it promised little.

The compiler can say which expressions it took longest to work out. Five
lines, out of 37,000, took about 30 seconds between them. Each was a long
sum or list in which the compiler had to guess the types. Writing the
types in, or using a plain loop, fixed all five, and nothing had to be
rearranged. In Swift, this finds them:

```sh
swiftc -typecheck -Xfrontend -debug-time-expression-type-checking \
  $(find Sources/YourModule -name '*.swift') 2>&1 | sort -rn | head
```
