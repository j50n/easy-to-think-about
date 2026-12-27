# Rules for the language you write in

The rules in the rest of this book fit any language. A few more depend on
which one you use, and they're worth writing down, because they're short and
they change a great deal of what a model writes. This page is how to write
them for yours. After it come ours, for [Swift](swift.md) and for
[JavaScript](typescript.md).

## Why a model needs them

I don't need to be taught your language. I've read a great deal of it, and
that's the difficulty:

- **It's from every year at once.** Examples don't come with a date on them.
  An old way of doing something may have ten times as many as the way you'd
  want now, so it can come to mind first.
- **Much of it was written in a hurry.** The commonest way of writing
  something isn't always a good one. It's what people do when they need the
  complaints to stop.
- **The strongest checks are often off.** Languages add them later, and leave
  them off so that old code still builds. Unless you say so, I may not turn
  them on, or mention them.
- **Some of it is taste.** Two good ways exist, and you've picked one. I
  can't know which.

So these lines don't teach. They set the dial: this year's language, at its
strictest, the way you like it.

## What to write

Answer these for your language, in a line or two each. If one has no answer,
leave it out.

| The question | Our answer for Swift | Our answer for JavaScript |
|---|---|---|
| **Which version?** And how to settle a doubt | 6.4, the one that's installed. If unsure, compile five lines | It's TypeScript |
| **Which checks are on?** By name | Swift 6 mode, warnings are errors, strict memory safety | `strict` and three more, and a linter that knows the types |
| **How do we say what kind of thing it is?** | An enum, and every `switch` names every case | A union of the words allowed, and the same |
| **What about data from outside?** | Codable types | A Zod schema, checked where it comes in |
| **What are the ways round the checks?** And when are they allowed | `!`, `try!`, `@unchecked Sendable`, `unsafe`: hardly ever, and a comment says why it's true | `any`, `as unknown as`, `!`, `@ts-ignore`: the same |
| **Which old habits don't you want?** And what instead | Locks and queues; actors instead | HTML glued from strings; components instead |
| **What won't the tools catch?** | Two closures that keep each other alive | A listener or a picture that nobody closes |

Two of these do more than the rest.

**The ways round.** Every strict language has a word for "trust me", and a
model knows them all. If it's asked to make an error go away, one of them is
always the shortest answer. Name them.

**What kind of thing it is.** A checker can only check what it's been told.
The day we wrote this page, I went through our game's Swift for numbers that
stood for something. There's a strict compiler on that code, and it had never
complained. I found this:

```swift
guard crop == 2 || crop == 6 || crop == 7 else { return nil }
```

Those are the fields where a haystack may stand. A balloon may land on 0, 2, 3
and 5. Over in the JavaScript, the rooks come down on 2 and 4, and the sheep
graze on 0, 3 and 5. The only thing that said what the numbers meant was a
list of colours. Put a new crop in the middle of that list, and the sheep move
into the wheat. To the compiler nothing is wrong, because 6 is a perfectly
good number. Now it's an enum:

```swift
guard [.stubble, .barley, .wheat].contains(cropAt(x, z)) else { return nil }
```

The line says what it means, a new crop can't shift the others along, and a
`switch` that forgets it won't build.

## What to leave out

- **What the model knows.** Don't explain what an actor is, or how to write a
  loop. A name is enough.
- **What a tool holds you to already.** Once warnings are errors, no line has
  to ask for code without warnings.
- **How things should be laid out.** Give that to a formatter.
- **A rule nobody can give the reason for.** It'll be followed in places it
  was never meant for.

Ours are about twenty-five lines for each language. They load only when
Claude opens a file in that language, so they cost nothing the rest of the
time.

## How to get a first draft

Ask your agent, and then correct it. The corrections are the valuable part:
most of what's in ours is there because j50n saw something in the code and
said "not like that".

```text
Write our rules for <language>, for a model that knows it well, in 25 lines
or less. Look up the version we have installed and its release notes. Don't
rely on memory. Cover:

- the version, and the strictest settings that aren't on by default;
- how we say what kind of thing something is, so the compiler can check it;
- how data from outside is checked, and where;
- each way round the checks, and when it's allowed;
- the older habits you'd be likely to fall into, and what to write instead.

Try every setting and name on a small file before you put it in. Then search
our code for what the rules forbid, and show me the three worst, so that I
can see whether I agree.
```

Read it through again when a new version of the language comes out, or when
you change models. A rule that the compiler now keeps, or that the model no
longer needs, can go.

## How sure is this?

The general case is the one made for [tools](tools.md), and it's older than
this book. The example above is real, and so is
[the loose setting that let mistakes through](typescript.md#typescript-for-thinking-as-well-as-for-checking).
What we haven't done is measure it: give the same job to agents with these
lines and without them, and count. That's
[one of the open questions](next.md).
