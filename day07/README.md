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

### A Few Days Later

After a few days of rest, I dug out my linear algebra college textbook and read
Chapter 1 on Gauss and Gauss-Jordan methods.  A couple of hours later, I had a
math-based solution that worked for Puzzle 1 and Puzzle 2.  It is significantly
slower for Puzzle 1 because it reduces the entire system of equations, even
though Puzzle 1 only needs a small subset.

I translate the instructions into equations as I parse them.  I use a `Hash` to
track variables in a given equation, and I can separate X and Y coordinates as
separate sets of equations.

```
"A is at 10606,13707"
becomes: A = (10606, 10707)

For X                           For Y
-----                           -----
1xA = 10606                     1xA = 13707
```

```
"B is +17,-161 from A"
becomes:     B = A + (17, -161)
     ==> B - A = (17, -161)

For X                           For Y
-----                           -----
-1xA + 1xB = 17                 -1xA + 1xB = -161
```

```
"D is between E and B"
becomes:          D = (E + B)
                      -------
                         2
     ==>         2D = E + B
     ==> 2D - E - B = 0

For X                           For Y
-----                           -----
-1xB + 2xD + -1xE = 0           -1xB + 2xD + -1xE = 0
```

All the instructions from the sample yield these systems of equations:

```
For X                                 For Y
-----                                 -----
 1xA                 = 10606           1xA                 = 13707
-1xA + 1xB           = 17             -1xA + 1xB           = -161
-1xD + 1xC           = -91            -1xD + 1xC           = 60
 1xE                 = 10379           1xE                 = 13888
-1xH + 1xG           = 0              -1xH + 1xG           = 0
-1xC + 2xSHOVEL -1xF = 0              -1xC + 2xSHOVEL -1xF = 0
 1xF                 = 9960            1xF                 = 13817
-1xB + 2xD      -1xE = 0              -1xB + 2xD      -1xE = 0
```

The augmented matrix for both systems is:

```
                                    S
                                    H
                                    O
                                    V
                                    E
    A   B   C   D   E   F   G   H   L           x       y

 /                                                         \
|   1   0   0   0   0   0   0   0   0   |   10606   13707   |
|  -1   1   0   0   0   0   0   0   0   |      17    -161   |
|   0   0   1  -1   0   0   0   0   0   |     -91      60   |
|   0  -1   0   2  -1   0   0   0   0   |       0       0   |
|   0   0   0   0   1   0   0   0   0   |   10379   13888   |
|   0   0   0   0   0   1   0   0   0   |    9960   13817   |
|   0   0   0   0   0   0   1  -1   0   |       0       0   |
|   0   0  -1   0   0  -1   0   0   2   |       0       0   |
 \                                                         /
```

I used the Gauss-Jordan method to handle the back propagation of resulting
values.  The resulting matrix is:

```
 /                                                         \
|   1   0   0   0   0   0   0   0   0   |   10606   13707   |
|   0   1   0   0   0   0   0   0   0   |   10623   13546   |
|   0   0   1   0   0   0   0   0   0   |   10410   13777   |
|   0   0   0   1   0   0   0   0   0   |   10501   13717   |
|   0   0   0   0   1   0   0   0   0   |   10379   13888   |
|   0   0   0   0   0   1   0   0   0   |    9960   13817   |
|   0   0   0   0   0   0   1  -1   0   |       0       0   |
|   0   0   0   0   0   0   0   0   1   |   10185   13797   |
 \                                                         /
```

The last row gives me the coordinates of the `SHOVEL`.  It couldn't quite
resolve `G` and `H`, but they don't contribute to the solution so it doesn't
matter in the end.

The algorithm takes O(n<sup>3</sup>) for an n x n matrix.  It resolves the real
input, including `SHOVEL` and `X`, in the **1,200&ndash;1,300ms** range.
