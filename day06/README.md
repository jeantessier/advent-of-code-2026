# [Day 06](https://adventofcode.com/2026/day/6)

## Puzzle 1

The graph makes a connected grid.  I made all connections bidirectional while
reading the graph.  Nodes with two connections are the corners.  Nodes with
three connections are on the edges.  Nodes with four connections are internal
nodes.

I can calculate the distance between each pair of corners.  The largest
distances are the diagonal of the grid, the center is at their halfway mark.

For each corner, I gather all the nodes within this center distance.  I get one
set per corner.  Only the center is in all the sets, so I find it by calculating
the intersection between all the sets.

## Puzzle 2


