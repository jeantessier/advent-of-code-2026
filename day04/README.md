# [Day 04](https://adventofcode.com/2026/day/4)

## Puzzle 1

Recursively grow possible instructions prefixes that can generate the barcode,
then pick the shortest.

Special cases for all-`?`, like `???`, and when there is only one color, like
`??b?????`.  These can be solved with a single instruction, `r` and `b`
respectively.  Degenerate cases like `????????o` took a long time to compute
otherwise.

On my first try, I assumed all the barcodes would be unique and I stored the
resulting instructions in a `Hash`.  I got an undercount, and it took me a
moment to realize what was happening.  Once I switched from a `Hash` to an
`Array`, I got the solution right away.  Well &mdash; sixteen seconds later.

## Puzzle 2

Instead of a bunch of small barcodes, I have one ginormous one.  There are six
colors, so a barcode of size `n` has `6<sup>n</sup>` permutations.  The problem
space grows exponentially (literally) with the length of the barcode.

I started looking for patterns in the position of knows colors.  For example,
the barcode `rgbrgbrgbr` has the following pattern:

```
r => [0, 3, 6, 9]
g => [1, 4, 7]
b => [2, 5, 8]
```

There are three colors, so the minimal instruction will be of size 3.  If I take
the **modulo 3** of each position, I get:

```
r => [0, 0, 0, 0]
g => [1, 1, 1]
b => [2, 2, 2]
```

So maybe I try successive values of _size_ until I get that for each color
present, the modulo is the same of all its position, and it is different across
colors.

That worked for the samples from Puzzle 1, but not for its real input.

What this heuristic is looking for is that a given color cycles through the same
position in the instructions as they are repeated, and that different colors
don't collide.  We don't care about free spaces; they will either be claimed by
some color or remain free.

But it is possible for the same color to occupy to separate cycles in the
instructions.  For example, the barcode `v?vy?v` has two colors, so the
instructions will be at least of length 2.

Positions of colors in `v?vy?v`:

```
v => [0, 2, 5]
y => [3]
```

The positions in `v?vy?v` modulo instructions of length 2:

```
v => [0, 0, 1]
y => [1]
```

Here, `v` has two different modulo values, and one of them is shared with `y`.

The positions in `v?vy?v` modulo instructions of length 3:

```
v => [0, 2, 2]
y => [0]
```

Again, `v` has two different modulo values, and one of them is shared with `y`.

The positions in `v?vy?v` modulo instructions of length 4:

```
v => [0, 2, 1]
y => [3]
```

Here, `v` still has multiple values, but there is no overlap between `v` and
`y`.  This turns out to be the key to the solution.  The modulo values hint at
cycles for that color with a key of length `n`.  As long as the values are
distinct, the colors won't collide at any position.  All I need to do is
calculate the modulo of ever-increasing sizes until I find one with all distinct
modulo values.

I tried this new approach with Puzzle 1 and the runtime went from 16,422ms down
to **109ms**.

Puzzle 2, with its single 20,000 character barcode, finished in **6,072ms**.
