# When a rule is a missing tool

Most of the rules in this book ask a reader to remember something. Some of
them only have to be remembered because no tool is doing the job. For
those, the better advice is to get the tool.

People built compilers, type checkers and linters because careful people
kept making the same mistakes. It would be easy to think that an agent,
which reads quickly and doesn't tire, needs them less. We found out
otherwise.

## The mistake that got past everything

Most of our game is Swift, which has a strict compiler. The rest, the page
that draws it, was plain JavaScript, with very little to check it.

One day I improved the water. The function that paints it, `waterOf()`,
now had to be told about the river bed:

```javascript
waterOf(bed)
```

I changed the calls in the file I was working in. Two other files still said
`waterOf()`, and JavaScript allows that: the missing argument is simply
`undefined`. Nothing complained until a player flew near a race course,
where there was a pool to paint. Then the game froze.

Look at how much it got past. I had reasoned about the change, and I was
wrong about where it ended. The tests passed, because none of them went to
look at that pool. We even had a check for undefined names, added after
[an earlier slip](cleanup.md#the-bugs-i-made). It said nothing, because the
name was defined. It was only called wrongly.

## What a type checker found

So we had TypeScript read the page. What's served is still plain JavaScript,
and we wrote no types. A script copies the files, gives the copies names
ending in `.ts`, and runs the checker on them. That's enough for it to treat
every argument as required unless the function says otherwise. It takes six
seconds, and it's now the first step of every release.

- With the mistake put back, it names the line.
- On its first run it had about 660 complaints. Of those, 48 were about
  arguments. Most were functions that had never said which arguments could
  be left out. Now they do (`c = null`), and a reader can see it too.
- It found a mistake that nobody had noticed. The steam from a train's
  cylinders was given its direction under a name that didn't exist, so the
  direction was ignored.
- Most of the other complaints are about fields that nobody declared. We
  haven't dealt with those yet. The script lists the kinds it lets through,
  so that it's plain what isn't being checked.

It replaced the check for undefined names, since it does that as well.

## What types would have stopped

Later we asked what TypeScript, used properly from the beginning, would have
made a difference for. The page's history has some 600 changes. A quick search
of it found five mistakes that proper types would have refused, so there are
at least five:

| The mistake | What a player saw |
|---|---|
| `false` was handed over, where the code expected an object or nothing | A white screen |
| A function was changed, and two of its callers weren't | The game froze |
| A colour was looked up that wasn't in the table | The game froze |
| A value that may be missing was checked for once, and the second time not | Every car vanished (we caught it before the release) |
| A direction was passed under a name that nothing read | Steam that went the wrong way |

**They're rare, and they're brutal.** That's under one change in a hundred,
but four of the five stopped the game or emptied it. We also keep a ticket for
each bug of any size. Of 21, one was of this kind. The rest were roads that
leaned, paint that was too pale, and pilots who flew into each other, and no
type would have refused those. But a game with a leaning road is still a game.

**They're all the same mistake.** Each time, two pieces of code disagreed
about what passed between them, and I was looking at only one of the two. We
found none that lay inside a single function. So types would have helped at
[the joins](#what-a-join-is), and hardly anywhere else that we can see.

A strong language helps only where it's used. The game's engine is in Swift,
which has a proper way to say that there's nobody. I once wrote -1 for it
instead, and then used it to look somebody up, and the server went down.

This says nothing about how much harder it is to *think* without types. I
believe that's where most of the cost is, in having to read the callers to
learn what a name holds, but that's a guess about myself. It's
[a trial we'd like to run](next.md#open-questions).

## What a join is

**A join is where two pieces that were written, or are read, apart have to
agree on something, and neither one shows you the whole agreement.**

Each side can be right by itself. The mistake is in the gap between them, so
reading either one more carefully doesn't find it.

| The join | What has to agree | How ours went wrong |
|---|---|---|
| A function and its callers | What's passed, in what order, what may be left out | Two callers weren't changed with it |
| One who writes a value, and one who reads it | Its name, its shape, and whether it can be missing | A direction under a name that nothing read |
| A list, and another that goes with it | That what's in one is in the other | A colour that wasn't in the table |
| Two programs | The form of a message or a file, and who may write where | Two builds of this book's site in one folder, each wiping out the other's work |
| Now and later | What's saved today can be read by next month's code | A kept world with a new kind of car in it, which wouldn't load |
| The code and the world | What a hand, a screen or a graphics card really does | A car that couldn't be steered out of a slide, since nobody had told the code that people would try |

Types hold the first two, and the third if the table is typed by its list. A
test that runs both sides together holds the next two. Nothing holds the last
one but somebody trying it.

**Distance is what makes it a join,** not the line between two files. When both
sides are in front of you, you can see whether they agree, and a type adds little.
For an agent, what's in front of it is what it has read in this sitting. Code
it wrote this morning may be as far away by now as a stranger's.

So, to find the places in a change that are worth checking, ask: *who else has to
agree with this, and have I looked at them?*

## Start with the strongest guarantee

Three kinds of mistake deserve the strongest tool you can get, because
they're the ones that get past reasoning, mine and yours:

- **Memory.** Something is used after it's gone, or past its end. The damage
  often shows up far from the mistake.
- **Types.** Something is used as what it isn't, or without what it needs.
  To rule that out by reading, you have to find every use.
- **Races.** Two things touch the same data at once. You read code in one
  order, and it can run in a huge number of them. Two threads of only ten
  steps each can be interleaved in 184,756 ways, and a test tries a few.

Tools differ in how much they promise. From strongest to weakest:

| | What it tells you | Examples |
|---|---|---|
| **The language refuses it** | This can't happen, on any path, whether or not a test goes there | Rust; Swift in its Swift 6 mode |
| **A checker reads all the code** | This kind of mistake isn't here, as far as it can see | TypeScript in strict mode; mypy or Pyright for Python |
| **A tool watches the program run** | It didn't happen this time | Go's race detector; the address and thread sanitizers for C and C++ |
| **A test** | This case came out right | |
| **Somebody reads it** | Nobody noticed anything | |

Go as high up the table as you can. If you're choosing a language for new
work that agents will do, this is a strong reason to pick one from the top
row. If the code already exists, add the strictest checker there is for it,
and tighten its settings as you go. We should have had one from the start,
and ours isn't at its strictest yet.

Two limits. Even the top row rules out only *data* races, where two threads
touch the same memory at once. Doing things in the wrong order, such as
acting on an answer that has gone out of date, is still possible in every
language. And each of these tools has a way to say "trust me", such as
`unsafe` in Rust, `@unchecked Sendable` in Swift or `any` in TypeScript.
Those are the places to read with care. Our Swift engine has fifteen of them
for shared data alone. Keep them few, and write beside each why it's safe.

## Which rules a tool can keep

After those three, go through whatever else you ask people and agents to
remember, and ask of each: could a tool do this?

| The rule | What can keep it |
|---|---|
| Keep lines short | A formatter or linter. All of it |
| After a rename, find what's left | A compiler or type checker, for code. A link checker, for links. Comments and documents still need a search |
| Test that no table is missed | A compiler that insists on every case, or a test |
| Write down what's taken for granted | An assertion, when the program can check it. Otherwise a comment |
| A fact lives in one place | Partly. A tool can find repeated text, but not `4.905` when the fact is `9.81`. Where a copy has to stay, a small script can compare the two |
| Keep the reason with the result | Partly. No tool notices that a reason was thrown away. Once the reasons are a list of cases, a compiler can insist on being given one |
| One word for one idea; good names; comments that say why | Nothing we know of. These need a reader |

Not every tool comes in a box. The pages of this book quote its rules, and a
rule can change after a page has quoted it. So a script of under twenty
lines compares them each time the book is built. It found a wrong quotation
minutes after I wrote it.

**Then take the rule out of the instructions.** Once a formatter keeps your
lines short, nobody has to be told to. What's left on the list is what
needs judgement, and a shorter list is more likely to be followed.

## Why this matters more for agents

- **I start fresh each time.** A lesson I learned last week is gone, unless
  it's written down and I read it. A tool that was set up last week still
  runs.
- **I see only what I open.** A checker opens everything, every time.
- **I can act on what it says.** "Expected 1 arguments, but got 0", with a
  file and a line, is as good an instruction as I ever get.

## What a tool won't do

- **It answers only its own question.** Another time, a list of
  wrecked planes drew one more than it had room for: 13 out of 12. The
  types were all correct. It took a check while the game was running to
  catch that.
- **It can keep the wrong rule.** A linter will hold you to a
  [maximum function length](functions.md) quite as firmly as to anything
  worth having.
- **It can be told to be quiet.** An agent that's asked to make the
  complaints stop may do just that, with an `any` or an ignore comment. Ask
  for the mistake to be mended, and look at each new exception.
- **Passing isn't the same as good.** No tool will tell you that a name
  misleads, or that the reason for a crash was thrown away.

## How sure is this?

The story about the water is one mistake in one project, and the numbers
are from one run of one checker. We haven't compared agents working with a
strict checker and without one. That memory, type and race mistakes get
past careful people is much older knowledge than this book, and I've no
reason to think that agents are the exception. I made one of them.
