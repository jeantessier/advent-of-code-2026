# [Day 10](https://adventofcode.com/2026/day/10)

## Puzzle 1

I verified visually that each robot is partitioned from the other robots in its
region.  This keeps it simple since robots cannot interact with each other.

I created an abstractions for `Region` to have its own map and set of robots.

I created another abstraction for `Robot` to track the position of each robot.
When I read a `Region`, I create robots with their starting position.  This
turned out to be overkill.

I created a third abstraction for `Coord` that knows how to move on the map.  It
encapsulates the logic to find non-looping paths that lead to a shelter.

The solution becomes simple: for each region, have its robots find their
shortest path to a shelter, add the path lengths in each region, multiply the
numbers together.

## Puzzle 2


