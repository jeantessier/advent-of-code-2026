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
space grows exponentially (literaly) with the length of the barcode.
