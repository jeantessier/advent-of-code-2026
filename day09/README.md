# [Day 09](https://adventofcode.com/2026/day/9)

## Puzzle 1

I took a straightforward approach and created a bunch of helper methods to
look at neighboring cells and determine connectivity.

## Puzzle 2

I switched to ASCII art to render the board.  I extracted `Coord` and `Trace`
classes to encapsulate the logic to traverse the map and reason about tile
connections.

After 24 hours, I had a depth-first search version that worked on the samples
but blew the stack with the input.  Another 4 hours to replace some recursion
with iteration got me a solution that didn't crash anymore, but still looked at
too many possibilities.

> Ruby had no trouble computing 6<sup>1681</sup>, which is a 1,309-digit number.

I looked for ways to simplify the graph before launching the search.

- If a tile has only two neighbors, then it has to be a connector for them.
- If a tile has two neighbors connecting to it, then it has to be a connector
  for these two neighbors.
- I drew up a list of the endpoints of all segments.  If a broken tile is at
  one end of a segment, and this segment ends on one of the tile's neighbors,
  then this tile connect to that neighbor since it would turn the segment into a
  closed loop.  If the tile has only one other neighbor, then this tile can only
  be from the segment to this other neighbor.
  
  In this example, the `LJ` segment at the bottom goes from `x` to `y`.  The
  tile at `x` can only be `F` or `|`.  But if it were an `F`, then the tile at
  `y` would have to be `7` and it would create an illegal loop.

    ```
    ....      ....      .z..      ....
    J..L  =>  JxyL  =>  JxyL  =>  JF7L  WRONG!!!
    #LJ#      #LJ#      #LJ#      #LJ#

  
    ....      ....      .z..      ....
    J..L  =>  JxyL  =>  JxyL  =>  J|.L  RIGHT!!!
    #LJ#      #LJ#      #LJ#      #LJ#
    ```

After applying these rules repeatedly, I can actually resolve all broken tiles.
It works in about **2 secs**.
