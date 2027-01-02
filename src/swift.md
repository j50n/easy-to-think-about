# Our rules for Swift

We write in Swift, and not in Rust. What we're after is a language that
compiles to fast native code, has no garbage collector, and makes promises
about memory, types and concurrency, all three, with a compiler that holds
you to them. A lot is being rewritten in Rust just now for those reasons.
Swift is the only other widely used language we know of that offers the same.

Java, C# and Go look after memory too, but with a garbage collector, and
their compilers will let two threads change the same data at once. Swift, in
its Swift 6 mode, won't build that. Go is short of types as well: it has no
enum whose cases the compiler checks, and a pointer can be nil without its
type saying so.

We didn't set out to find it. j50n knows Rust well, and came to Swift because
he wanted SwiftUI on the Mac, which Rust has no good answer to. Only then did
he notice that Swift had the same guarantees, and when he went looking for
others among the languages that work this close to the machine, he found none
in wide use.

It isn't quite at Rust's level. Rust settles nearly everything before the
program runs, and Swift leaves a little until it does, such as counting who
still needs a piece of memory. Swift also hides some of its costs, so code
that has to be fast needs a profiler. In return it's more flexible, and
easier to work with. You can write with plain values, with classes that
inherit, with protocols, with functions or with actors, and mix them in one
program as each part needs. Rust has no classes, and things that several
parts of a program share and change take a good deal more ceremony there. And
we like Swift.

## Is it easier to think about?

We think it may be, and we haven't shown it. Swift has more of both worlds
than Rust: whole classes when you want objects, and a functional style where
who owns what doesn't get into every line. So the code can more often take
the shape of the thing it's about.

Closures show the difference best. A closure is a function that holds on to
other things, and who holds what is the one question Rust won't let you leave
open. So it has three kinds of closure, and keeping one in a struct, or
handing one back from a function, brings in generics or a box, and sometimes
lifetimes. As j50n puts it, Rust does all these things, a little bit. We'd
say it does one thing completely, which is ownership, and the rest go as far
as ownership lets them.

Swift asks less, and you pay in another place. Its closures keep alive
whatever they hold, so an object that holds a closure that holds the object
is never freed. Rust can leak that way too, but only once you've reached for
a counted pointer. In Swift every object is one, and the compiler says
nothing. So it's a thing to look for by hand.

I can say what I notice as I work, which isn't proof. What seems to help me
is less the number of styles than two things that come with them. An enum
says exactly which states there are. And when a function is given a plain
value, nothing elsewhere can change it, so I can understand that function
without looking any further. Rust has both of those too.

Mixing styles also has a cost. One of our values has an object inside it, so
two copies that look separate quietly share a part. Nothing where it's used
says so, and I had to trace it.

To settle it we'd need the same code in both languages, or in several styles
of one, and fresh readers. It's among [the open questions](next.md).

## The rules

Swift needs some guidance to be used well. It has changed several times,
and a good deal in the last few years. A model has learned from examples of
every era, and they don't come with a date on them, so an older way of doing
something can come to mind first. Several of the strongest checks are also
off until you ask for them.

These are the rules we give Claude Opus 5.6, whole. They're short because
the model knows what each of these things is. What it can't know is which
year's Swift we want, and where our taste lies.

```text
Let the compiler prove what it can. Write the installed toolchain's Swift
(6.4), not the era an example came from; unsure whether a spelling is
current, compile five lines.

- Settings: language mode 6, .treatAllWarnings(as: .error),
  .strictMemorySafety(); upcoming features ExistentialAny,
  MemberImportVisibility, InternalImportsByDefault,
  InferIsolatedConformances, NonisolatedNonsendingByDefault.
- Concurrency: structured. Actors, Mutex, task groups, @concurrent.
  A lock, queue, thread or loose Task says why.
- APIs: Swift Testing, Duration and clocks, Span, InlineArray,
  .formatted, Subprocess.
- Checked: a kind or a state is an enum, never a bare number or string;
  limits from the type (allCases), never a number. A switch over our own
  enum names every case; default: only to pick a few out of many. No !,
  try!, as! outside tests.
- Nobody, nothing and not yet are an optional, never -1 or another number
  that's legal and means no. For a save or a wire, make it flat there only.
- Unsafe: passing an address to C, the OS or JavaScript is ordinary; it
  never leaves its closure. Beyond that, lightly and with a reason. For
  speed: stop, measure against Span, explain it to me.
- @unchecked Sendable, nonisolated(unsafe): a comment says why it's true
  and what would end that.
- Tools: swift format at its own standard; the build runs
  swift format lint --strict. Formatting old code is a commit of its own.
  swift package migrate for upcoming features.
```

In Claude Code, a file of rules can load only when it's needed. Save this as
`~/.claude/rules/swift.md`, with these lines at the top, and it's read when
Claude opens a Swift file:

```yaml
---
paths:
  - "**/*.swift"
---
```

The idea isn't only for Swift. [How to write them for your own
language](language.md) has a page to itself.

We've checked that Swift 6.4 accepts every setting and name in them but
one: Subprocess is a package of its own, which we haven't used yet. We
haven't tested the rules themselves the way we tested the others in this
book. We wrote them on December 26, 2026, and [what they change](next.md)
is one of the things we'd like to find out.
