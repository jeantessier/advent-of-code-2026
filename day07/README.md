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

I simplified the handling of rules and I tried to repeatedly resolve names based
on newly available dependencies.  In spite of this, there are a lot of
instructions that remain unreachable, no matter what I try.

This
[comment on Reddit](https://www.reddit.com/r/adventofcode/comments/1yfi195/day_7_part_2_imposter_syndrome/)
talks of Gaussian elimination.  I am not familiar at all with that branch of
mathematics.  It solves systems of equations after you put them in a matrix.  At
this point, I don't know how to translate the problem into a set of equations,
and I wouldn't know how to then translate the equations into a matrix.

I'm throwing in the towel after 25 hours.

After a few days of rest, I dug out my linear algebra college textbook and read
Chapter 1 on Gauss and Gauss-Jordan methods.  A couple of hours later, I had a
math-based solution that worked for Puzzle 1 and Puzzle 2.  It is significantly
slower for Puzzle 1 because it reduces the entire system of equations, even
though Puzzle 1 only needs a small subset.
