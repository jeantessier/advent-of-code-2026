# [Day 03](https://adventofcode.com/2026/day/3)

## Puzzle 1

Find the coordinates of each tree.  For each tree, look for squares of
increasing size with that tree in the top left corner.  I can short-circuit some
evaluations by skipping the last row, the last column, and sizes that would go
outside the map.

I tried an optimization.  Instead of trying all possible sizes from a given
tree, I only need to check between it and the other trees on its row (using
`Array#combination`).  I should be looking at fewer candidates, since I start
from two trees already.  But the extra overhead made it take even longer than my
initial solution.

## Puzzle 2

I used a similar approach to Puzzle 1, but checking for squares for a given tree
was more complicated.  Moving from the "top left corner" to the "top right
corner" with a size of 2 could mean "2 left, 0 down" or "1 left, 1 down".  I
could eliminate "0 left, 2 down" because that would be a square rotated 90&deg;
and my starting point was actually the top right corner.

It was much more difficult to limit the size of squares to consider.  I ended up
using the same large size everywhere, which meant considering many squares that 
couldn't possibly fit in the map.  That pushed up the runtime dramatically.
