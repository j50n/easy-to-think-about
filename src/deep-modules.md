# How it fits with deep modules

If you use agents for refactoring, you may know Matt Pocock's skills for
them, [`improve-codebase-architecture`][ica] and
[`codebase-design`][design]. They ask an agent to look for *shallow
modules*, whose interface is nearly as complicated as what's inside, and
to make them *deep*: a lot of behaviour behind a small interface. The idea
of depth is John Ousterhout's, from *A Philosophy of Software Design*.

We already used a version of the first one, and it fits what we measured
well. It works at a different scale: it asks where the walls should go,
and these rules are mostly about what's written on the doors.

## Where they agree

- **Locality is "one fact in one place".** Our five copies of gravity are
  a good example of the problem: five pieces of code each knew how a shell
  falls. Now the tanks, the page and the tests ask one small function how
  high to aim, and the knowledge sits behind it. That's a deepening, even
  though it's only a few lines.
- **Depth is measured at the interface.** The skill says so directly, and
  it means that the length of what's behind the interface isn't the point.
  Our trial of long and short functions came out the same way.
- **Splitting can hide bugs.** The skill warns about small functions
  extracted so that they can be tested, while "the real bugs hide in how
  they're called". Our bug hunt leaned that way too.
- **Send someone who hasn't seen it.** Both use an agent with a fresh
  context to find the friction.

## What each one adds

**The skills have something these rules lack: a glossary.** They keep the
project's words in a `GLOSSARY.md`: one meaning for each, the words to
avoid, and a longer name for any word that would otherwise mean two things.
That's "one word means one thing", written down where the next agent will
find it. Names were half of our complaints, so this may be the most useful
part of all. Our own version had left it out, and we're putting it back.

**These rules add three things.** They look inside the module, at the names
and comments where most of our readers' time went. They ask for a real job
with a known answer, before and after, so that you can tell whether the
work helped. And they ask that a reason isn't lost on the way out.

That last one is a useful check on depth. Our engine hid why a plane had
crashed behind a very small interface: "it crashed". The interface was
small because it left out something that callers needed.

## Which to use when

- **Small changes keep touching many files:** use the architecture skill.
  The walls are in the wrong place.
- **Readers keep opening the wrong file:** use these rules. The walls may
  be fine, and the signs are wrong.
- **You can't tell:** [run the trial](try-it.md). The list of lost time
  will show you which one you have.

[ica]: https://github.com/mattpocock/skills/tree/main/skills/engineering/improve-codebase-architecture
[design]: https://github.com/mattpocock/skills/tree/main/skills/engineering/codebase-design
