# What the cleanup bought

The complaints from the leading question were the to-do list. I went
through them, changed 49 files, and gave new readers the same three jobs.
Later, new readers did the same jobs again with the plain question, on
the code from before and the code from after. In all, six readers did each
job before the cleanup, and nine after it.

About fifty automatic checks came out exactly as before. I did break one
thing that they didn't reach, and it's [below](#the-bugs-i-made).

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
number had been at the top of the lists, and it was gone from them.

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

The fix was a list of causes, with the cause carried along in the event:

```swift
// Cut down
enum Doom {
  case shot, ground, water
  case wall, tree, car, train
}

// Before: wreck(plane)
wreck(plane, on: .tree)
```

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
comment: "What there is to know of each make", when other files had tables
of their own.

So I mended the comment. It now names some of the other tables. In the
last rounds, all twelve readers who planned the van (six of them
[with a glossary](glossary.md)) still had the tables
on their lists, and ten put them first. Nine added that the comment names
only some of them. The comment had never been the problem.

## We tried a cure

Later that day we built the ice cream van for real, and joined up the
tables on the page as we went. Two rows now hold what seven tables and
switches had held: one for a car seen close to, and one for a car far off.

Then ten new readers planned a farm tractor, five on the code from before
the van and five on the code from after it. I'd written down what I
expected. Half of it was wrong.

- **The change got smaller.** On the page, a new vehicle needs an entry in
  two places instead of seven.
- **The complaint didn't go away.** Finding all the places was still first
  on all ten lists. After the cure, readers complained about what we hadn't
  joined up: the places in the engine, and a comment that names only some
  of them.
- **Nobody missed a table,** before or after. A careful reader finds them
  all, and pays for it in searching.
- **I had missed one.** The code that loads a saved game refused any vehicle
  numbered above 4, and the van is number 5. In some games with the van in
  them, the save wouldn't have loaded.

```swift
// 4 was the last make of car, on the day this was written.
Make(rawValue: UInt8(r.count(4)))
```

A search for the name of any car goes straight past that 4. All five
readers of the older code said it would have to change. I was the one doing
the work, and I didn't see it. Four of the five who read the finished code
reported it as a bug, though nobody had asked for bugs.

So joining the tables is worth doing, and it isn't the whole cure. The rest
is to leave no copy that the compiler can't see. That 4 should have been the
list of makes itself, and then there would have been nothing to remember.

The two versions differ by more than the tables. The later one also has a
van in it, which is one more example to follow. So take this as a good look
and not as proof.

## The bugs I made

**A name.** I called the shell's gravity `falls`, and the next three
readers objected, because `falls` was already a bullet's drop and a
walking person's falling speed. I'd broken a rule about names while
tidying names. It's still called that, and readers still complain. That's
why the rule says to search first.

**A crash.** I removed a table called `DRIVES` and missed one place that
used it, in a branch that ran only when a town driver spoke near you. It
would have thrown an error in the middle of the game. Every test passed.
All three readers who were planning the ice cream van came across that
line, and all three reported it, though nobody had asked them about bugs.

JavaScript has no compiler to catch that. I added a check for undefined
names, and before long a different mistake
[went straight past it](tools.md#the-mistake-that-got-past-everything). Now a
type checker runs before every release, as it should have from the start.
The order of work I'd recommend is to tidy, to
test, and then to have somebody new read it.
