# Where readers lost time

Every reader in our trial was a fresh agent. It got the code, one job, and
nothing else that would tell it where things were. The jobs were small and
ordinary:

1. **Change a number.** Make the tank's shell drop faster as it flies.
2. **Add a thing.** Plan an ice cream van that drives itself round the
   towns.
3. **Explain something.** "Nobody was shooting at me, and suddenly my
   plane was a wreck." What are all the ways that can happen?

Each prompt ended by asking for a list called "Where I lost time". Across
27 readers that came to 157 complaints, and I sorted them:

| What cost them time | Complaints | |
|---|---:|---:|
| One word used for several things | 40 | 25% |
| A name that says something other than what the code does | 38 | 24% |
| A comment that's untrue, incomplete or in the wrong place | 44 | 28% |
| A fact copied, left as a bare number, or in disguise | 11 | 7% |
| Something that isn't where you'd look | 11 | 7% |
| Everything else | 13 | 8% |

So half was names, and more than three quarters was names and comments.
All but one of the 27 readers complained about a name.

**A caution.** The prompt asked for "each name, file or comment that sent
you to the wrong place", so it was tilted towards names and comments. Take
the order of the list as a strong hint, and the exact shares as a rough
one. "Everything else" includes eight complaints about a folder that we'd
taken out of the copies ourselves.

## One word, several things

`traffic` was a class, a step of the simulation, a constant, a lookup and
something the page asked for. Eight of the nine readers who had to add a
vehicle complained about it.

`muzzle` was a speed in one file and a length in another. `Raider` was an
enemy tank, and also a pretend player in a test. There was a `wreck` for
cars and a different `wreck` for planes.

Agents find their way by searching. A word with five meanings returns five
sets of results, and the reader has to open them all to learn which one
matters. A person with an editor has the same trouble, more slowly.

## A name that misleads

`Crash.swift` was only about cars. Planes hitting things were in
`Clip.swift`, named for clipping treetops. All six readers who were asked
what wrecks a *plane*, before I renamed the two, complained about it.

`Late` sounded like timing. It held every car that was stopped and why.
Inside it, `left` meant an abandoned car, and not a direction.

Names like these are often right on the day they're given. Then the code
grows and the name stays.

## A comment that's believed

There were three kinds:

- **Stale.** One said that you can't get into the town's cars. Once, that
  was so. Readers planning a van had to go and find out which to believe.
- **Incomplete.** One headed a table with "What there is to know of each
  make". Seven other files had tables like it. A comment that claims to
  be the whole story stops a reader from looking further.
- **Misplaced.** One function's comment had ended up above a different
  function. All six readers who came that way noticed.

Nothing checks a comment, so they go wrong quietly. The useful ones say
why, or what was tried and failed, because the code can't say that itself.

## What nobody mentioned

No reader complained of a long function or a long file, though the code
has plenty of both. The prompt didn't ask about length, so silence proves
little. That's why we gave length [a trial of its own](functions.md).
