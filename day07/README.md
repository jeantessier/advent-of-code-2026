# [Day 07](https://adventofcode.com/2026/day/7)

## Puzzle 1

I wrote an engine that parses instructions and connects lambdas together as it
goes.  At the end, I just ask it for `SHOVEL` and it unwinds everything as
needed.

## Puzzle 2

I couldn't find a rule for `X` in my engine, so I assumed it would be some
out-of-the-box thinking problem.  I wasted a lot of time trying to get all known
coordinates and see if they might print a big X.

After looking for clues on Reddit, it turned out there was a rule for `X` after
all.  I just wasn't parsing it properly.  It turns out there are a lot of cases
that I ignored and that didn't impact solving for `SHOVEL`.  The engine from
Puzzle 1 won't cut it.  I must go back to the drawing board.

Some locations can participate in multiple instructions.  Only some of these
might be needed to resolve a query.  All we need is for one of them to yield a
value.  It reminds me of how lightning strikes start with feelers, looking for
a path.  The first path that connects gets the full discharge.
