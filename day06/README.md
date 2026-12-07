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

It took me a long time to understand the problem.  For a while, I thought I had
to translate and/or rotate and/or scale the graph, but the math wasn't math'ing.

After re-reading it carefully for about the tenth time, It finally clicked.  If
I lay out the graph on a grid such that these specific nodes are at these
specific coordinates, the other nodes will fall in place according to the layout
of the graph.

```
(Y)

24

23

22. . . . . . . . . . 2-5-7
                      | | |
21. . . . . . . . . . 9-6-8
                      | | |
20. . . . . . . . . . 4-1-3
                      . . .
19                    . . .
                      . . .
18                    . . .
                      . . .
17                    . . .
                      . . .
16                    . . .
                      . . .
15                    . . .
                      . . .
14                    . . .
                      . . .
13                    . . .
                      . . .
12                    . . .
                      . . .
11                    . . .
                      . . .
10                    . . .
                      . . .
 9                    . . .
                      . . .
 8                    . . .
                      . . .
 7                    . . .
                      . . .
 6                    . . .
                      . . .
 5                    . . .
                      . . .
 4                    . . .
                      . . .
 3                    . . .
                      . . .
 2                    . . .
                      . . .
 1                    . . .
                      . . .
 0                    . . .
  0 1 2 3 4 5 6 7 8 9 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2  (X)
                      0 1 2 3 4 5 6 7 8 9 0 1 2 3 4
```

If I assume mu graph is laid out on a grid such that nodes `1`, `2`, and `3` are
at the specified coordinates, where would node `2026` land?  I can verify that
the Manhattan distances between these coordinates match the distances in the
graph.

| nodes | Manhattan | Graph |
|:-----:|:---------:|:-----:|
| 1, 2 | 47-29 + 59-30 = 18 + 29 = 47 | 47 |
| 1, 3 | 56-47 + 30-35 = 9 + 5 = 14 | 14 |
| 2, 3 | 56-29 + 59-35 = 27 + 24 = 51 | 51 |

Now, I can triangulate node `2026` from nodes `1`, `2`, and `3`.  Find the
distance from each node to `2026`, then find all _valid_ coordinates at that
distance from the node.  I get three sets of coordinates, and there should be
only one point that is in all three.

Because I'm using Manhattan distance on a grid, the sets of coordinates make a
diamond figure instead of a circle.  It is possible for edges of the diamonds to
overlap, generating a segment intersection instead of a single point.

I spent all day trying to figure out how to triangulate with the information I
had.  A
[comment on Reddit](https://www.reddit.com/r/adventofcode/comments/1ye3a9u/2026_day_06_part_2_this_one_was_so_hard_i_had_to/#lightbox)
pointed me to [Desmos](https://www.desmos.com/), which was very useful to draw
various points, segments, diamond figures, etc.

My initial solution tried to triangulate the target node `2026` from the three
known nodes `1`, `2`, `3`.  It worked for the sample, but failed with the real
input where the areas touch edge on, creating a segment for the intersection.
See the [visualization](https://www.desmos.com/calculator/r96jsq5tlx?lang=en) on
Desmos.

I tried to triangulate the corners based on nodes `1`, `2`, `3` and got a
segment for each one again.  But there was only one set of coordinates that
would match the size of the graph.  Once I had the coordinates of the corners,
I was able to triangulate node `2026` from them.

I finished with 90 minutes to spare before the next day.
