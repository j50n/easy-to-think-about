# Our rules for JavaScript

Our game has more Swift in it than JavaScript, about 42,000 lines to 27,000.
Yet when a player tells us that something's wrong, it nearly always seems to
be in the JavaScript. j50n noticed that, and it's why this page exists.

Some of it is fair. The JavaScript is the part you see and hear, so that's
where a mistake shows. A warning light that swings through its own post
would be just as wrong in Swift, and no compiler knows that a post is solid.
But a good share of it is the language, and there are tools for that. We use
five: TypeScript, a rule against `any`, Zod, a linter, and components for the
HTML.

## Why it's hard to think about

This is a function I might open in the middle of a job:

```javascript
export function drive(car, road, opts) {
```

What's in a car? Which of the options may be left out? Is `road` ever
`null`? The line doesn't say, so I go and find the callers, and then their
callers. I read a few and guess at the rest. A person who has worked there
for a year carries the answers in their head, and I
[start fresh each time](tools.md#why-this-matters-more-for-agents).

The language won't stop me if I guess wrong. A misspelled field is
`undefined`, and so is an argument that was left out. A number added to a
string is a longer string. The mistake goes on through the program and comes
up somewhere else.

## TypeScript, for thinking as well as for checking

The usual reason for types is that they prevent mistakes, and they do. The
other reason matters as much to me. With types, that first line answers my
questions, and I needn't open anything else. And unlike a comment, a type
can't go out of date without somebody being told.

It only works if the checker is strict. We ran one for a day at a loose
setting, and [it still found things](tools.md#what-a-type-checker-found).
Then we looked at what it was letting through. To get it going, I had told it
that our whole drawing library was `any`, and everything going to and from
the engine as well. Those are the two places where a mistake costs us most.
Every release said "types: none wrong", and I believed it.

## No `any`

`any` doesn't mean "I don't know what this is". It means "stop checking",
and it spreads: whatever you take out of an `any` is `any` too. It's the
quick way to turn JavaScript into TypeScript. Everything is renamed, `any`
goes in wherever there's a complaint, and the project now looks checked and
isn't. That's worse than plain JavaScript, because people trust it.

A model has seen a great deal of code that was moved like that, and will
write it unless it's told not to. I did.

Forbidding the word isn't enough, for two reasons:

- **It comes in without being written.** `JSON.parse` gives you an `any`, and
  so does the answer from `fetch`. The compiler says nothing even at its
  strictest. A linter that knows the types does.
- **It has disguises.** `as unknown as Car`, a `!` that says "never mind that
  it might be null", and `@ts-ignore` all do the same job.

When you truly don't know what something is, the word is `unknown`. Then the
compiler won't let you use it until you've looked.

## Zod, to say what the data is

TypeScript's types are gone by the time the program runs. So a type can say
what the server ought to send, and nothing checks that it did. With Zod you
describe the data once, and get both the check and the type:

```typescript
const Car = z.strictObject({
  kind: z.literal("car"),
  speed: z.number().nonnegative(),  // metres a second
  seats: z.int().min(1).max(8),
});
type Car = z.infer<typeof Car>;

const car = Car.parse(JSON.parse(text));
```

Most people come to it for the last line, the check where data comes in. The
description is useful by itself, and that's easy to miss. It says more than
a type can: that a speed is never negative, that there are one to eight
seats, that there are no other fields. It's
[a fact in one place](why/one-place.md), where the type and the check can't
disagree. When I want to know what a car is, that's the first thing I'd
like to find.

Check at the boundary: a message, a file, a form, an address, whatever the
browser had stored. After that, trust the type and don't check again. The
check takes time as the program runs, so it doesn't belong in a loop that
draws sixty times a second.

## Words that aren't only strings

Our page compares something with a word in quotes, such as `"landing"`, in
662 places, with 272 different words. Misspell one in plain JavaScript and
nothing complains. The comparison is just never true. People call code like
that *stringly typed*.

There's no need to give up the words, because TypeScript can hold you to a
list of them:

```typescript
type Gear = "up" | "down" | "stuck";
```

Now `"dwon"` won't build. I can also see every state there is, in one line.
[A bare number is worse](language.md#what-to-write), because it doesn't even
say what it stands for. Our page had those too.

HTML made by gluing strings together is the same thing on a larger scale. A
wrong attribute, a missing closing tag or a value that isn't there is all
just text. If some of that text came from a player, it may run as code. With
Preact or React you write the HTML as components, and each says what it has
to be given. The compiler checks them like any other function, and text
stays text. We chose Preact, because it's small and does the same job.

This is for pages that make their HTML in the browser. A server that sends
finished pages has the same choice to make in its own language.

## A linter, for mistakes and not for taste

A linter picks up what the types allow: a promise that nobody waits for, a
`switch` that has missed a case, a comparison that's always true. It's also
what keeps `any` out.

Most linters will hold you to a shape as well, and we turn that part off.
We've found [no reason to limit a function's length](functions.md), and
every complaint about shape is one more to read past on the way to a real
one.

## The rules

```text
Our JavaScript is TypeScript, checked and linted before every release. Let
the types say what a reader would otherwise have to go and find.

- Settings: strict, noUncheckedIndexedAccess, exactOptionalPropertyTypes,
  noImplicitOverride, erasableSyntaxOnly. typescript-eslint's
  strictTypeChecked, with switch-exhaustiveness-check and
  no-unsafe-type-assertion added.
- No any, written or let in. What isn't known is unknown until it's been
  looked at. A library without types gets them, for the parts we use.
- No way round it: no `as unknown as`, no `!`, no @ts-ignore. An `as`, or a
  rule turned off for a line, says beside it why it's true.
- Data from outside is described once, as a Zod schema: what may be there,
  between what limits, in what units. It's parsed where it comes in, and its
  type is inferred from the schema. Inside, trust the type.
- Nothing stringly typed. A word that means something is a union of the words
  allowed. What can be in one of several states is a union with a `kind`, not
  a row of optional fields. A switch over either names every case.
- HTML made in the browser is Preact components, in .tsx, with typed props.
  No innerHTML, and no HTML glued together from strings.
- Lint for mistakes, not for shape. No limits on the length of a function or
  on how many branches it has.
- Whoever opens a thing closes it, or says who does: listeners, timers,
  sockets, whatever the graphics card holds. The types won't tell you.
- Moving old code over: one file at a time, starting with those that import
  nothing. Add types and change nothing else, so that with the types taken
  off it's the old file. Mend what that turns up separately. Never write any
  to make it pass.
```

In Claude Code, save them as `~/.claude/rules/typescript.md` with these lines
at the top, and they load when Claude opens such a file:

```yaml
---
paths:
  - "**/*.{ts,tsx,js,jsx}"
---
```

## How sure is this?

We've tried what the rules name on a small file of bad habits, one habit to a
function, to see that something complains of each. We haven't tested the
rules themselves: that agents given them write better code, or make fewer
mistakes. We wrote them on December 27, 2026, and our own page is only now
being moved over, so some of this is a plan.

That players' reports nearly always lead to the JavaScript is j50n's
impression, and mine. I tried to check it in the history of the code, and
couldn't. Of 21 changes that mended something, seven touched both languages,
and only three were in the JavaScript alone.
