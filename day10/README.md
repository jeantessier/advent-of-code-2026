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

### A Few Days Later

Returning to the problem after a break, I figured I could map distances to the
nearest shelter for each path position instead of re-computing
`#paths_to_shelter` every time.  This will come in handy for Puzzle 2, but it
also gives me a ready solution for Puzzle 1.  I don't need to move the robot,
I just need to check the distance for its starting location.  The computation
went from **209ms** down to **101ms**.

## Puzzle 2

I tried progressively growing instruction sets.  For each non-terminal set, I
would try three follow-ups (discounting going backwards) and kept the ones that
make me progress.  I also tracked the shortest successful length encountered so
far, so I could skip instruction sets that would be longer than the current best
seen so far (initially &infin;).

With the sample data, it finds the correct minimum for the first two regions.
But for the third region, I get 35 instead of the expected 34.  This is because
that sample's shortest instruction set uses a `RRRLD` start to that blocks two
of the robots and lets the third robot to go where it needs to go.

```
Initial state:
#########################               travelled: [0, 0, 0]
#@..#...#@....#.#@......#               travelled delta: [0, 0, 0]
#.#.#.#.#.#####.#.#.#####               # instructions: 0
#.#...#.#.#.....#.#.....#               # instructions delta: 0
#.#######.#.###.#.#####.#               shortest path: [12, 24, 12]
#...#...#.#...#.#.#...#.#               shortest path delta: [0, 0, 0]
#.#.#.###.###.#.#.###.#.#               manhattan: [12, 12, 12]
#.#....S#.....#S#...#..S#               manhattan delta: [0, 0, 0]
#########################

After instruction 1 (right):
#########################               travelled: [1, 1, 1]
#.@.#...#.@...#.#.@.....#               travelled delta: [1, 1, 1]
#.#.#.#.#.#####.#.#.#####               # instructions: 1
#.#...#.#.#.....#.#.....#               # instructions delta: 1
#.#######.#.###.#.#####.#               shortest path: [13, 25, 11]
#...#...#.#...#.#.#...#.#               shortest path delta: [1, 1, -1]
#.#.#.###.###.#.#.###.#.#               manhattan: [11, 11, 11]
#.#....S#.....#S#...#..S#               manhattan delta: [-1, -1, -1]
#########################

After instruction 2 (right):
#########################               travelled: [2, 2, 2]
#..@#...#..@..#.#..@....#               travelled delta: [1, 1, 1]
#.#.#.#.#.#####.#.#.#####               # instructions: 2
#.#...#.#.#.....#.#.....#               # instructions delta: 1
#.#######.#.###.#.#####.#               shortest path: [14, 25, 10]
#...#...#.#...#.#.#...#.#               shortest path delta: [1, 1, -1]
#.#.#.###.###.#.#.###.#.#               manhattan: [10, 10, 10]
#.#....S#.....#S#...#..S#               manhattan delta: [-1, -1, -1]
#########################

After instruction 3 (right):
#########################               travelled: [2, 3, 3]
#..@#...#...@.#.#...@...#               travelled delta: [0, 1, 1]
#.#.#.#.#.#####.#.#.#####               # instructions: 3
#.#...#.#.#.....#.#.....#               # instructions delta: 1
#.#######.#.###.#.#####.#               shortest path: [14, 26, 11]
#...#...#.#...#.#.#...#.#               shortest path delta: [0, 1, 1]
#.#.#.###.###.#.#.###.#.#               manhattan: [10, 9, 9]
#.#....S#.....#S#...#..S#               manhattan delta: [0, -1, -1]
#########################

After instruction 4 (left):
#########################               travelled: [1, 2, 2]
#.@.#...#..@..#.#..@....#               travelled delta: [-1, -1, -1]
#.#.#.#.#.#####.#.#.#####               # instructions: 4
#.#...#.#.#.....#.#.....#               # instructions delta: 1
#.#######.#.###.#.#####.#               shortest path: [13, 26, 10]
#...#...#.#...#.#.#...#.#               shortest path delta: [-1, -1, -1]
#.#.#.###.###.#.#.###.#.#               manhattan: [11, 10, 10]
#.#....S#.....#S#...#..S#               manhattan delta: [1, 1, 1]
#########################

After instruction 5 (down):
#########################               travelled: [1, 2, 3]
#.@.#...#..@..#.#.......#               travelled delta: [0, 0, 1]
#.#.#.#.#.#####.#.#@#####               # instructions: 5
#.#...#.#.#.....#.#.....#               # instructions delta: 1
#.#######.#.###.#.#####.#               shortest path: [13, 26, 9]
#...#...#.#...#.#.#...#.#               shortest path delta: [0, 0, -1]
#.#.#.###.###.#.#.###.#.#               manhattan: [11, 10, 9]
#.#....S#.....#S#...#..S#               manhattan delta: [0, 0, -1]
#########################
```

So, there are times when I should consider backtracking.

### A Few Days Later

I tried various score functions to drive the algorithm towards solutions and
trim out candidates that would be longer than the current shortest path so far.

Alternative approach:

> I verified the assumption that each robot has a single path to its shelter
> that does now turn back onto itself.

1. Find the shortest path for each robot
2. Express each path as a set of `U`, `D`, `L`, `R` instructions
3. A solution **must** include each set of instructions, possibly with some
   no-op segments sprinkled in
4. Figure out how to combine the sets around shared sequences of instructions

Another alternative:

1. Each robot is a state machine
2. Instructions are transitions that move the robot between states
3. No-ops are transactions back to the same state
4. Figure out a set of instructions after which each robot in its end state

> I generated UML state diagrams for the samples using
> [PlantUML](https://plantuml.com/).
> ```bash
> java -jar ~/language/Java/PlantUML/plantuml-1.2026.10.jar *.puml
> ```

![First Region](sample_region_1.png)
![Second Region](sample_region_2.png)
![Third Region](sample_region_3.png)
