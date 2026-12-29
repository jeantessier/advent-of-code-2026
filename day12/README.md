# [Day 12](https://adventofcode.com/2026/day/12)

## Puzzle 1

Hypothesis: each wall has a single door, one position wide, in the center of the
wall.  Verified!  With this out of the way, I can reduce each mundane mode to
distances between pairs of doors, with &infin; when two doors don't connect.

Moving out one level, an _n_ x _n_ recursive room will have _n_ doors on each
side, and I can compute the shortest path between every pair.

0. mundane: _n<sup>0</sup>_ = 1 door per side
1. recursive 1: _n<sup>1</sup>_ doors per side
2. recursive 2: _n<sup>2</sup>_ doors per side

...

8. recursive 8: _n<sup>8</sup>_ doors per side

With four sides, there are _4n<sup>8</sup>(4n<sup>8</sup> - 1) / 2_ pairs of
doors.

Mundane: 4n<sup>0</sup>(4n<sup>0</sup> - 1) / 2 = 4(4-1) / 2 = 4(3) / 2 = 12 / 2 = 6.

First recursion: 4n<sup>1</sup>(4n<sup>1</sup> - 1) / 2 = 2n(4n-1) = 8n<sup>2</sup> - 2n.
For n = 5, that's **190** pairs.  For n = 19, that's **2,850** pairs.

| Level | Exponent | Equation | n = 5 | n = 19 |
|-------|:--------:|:--------:|------:|-------:|
| mundane | 0 | 8n<sup>2x0</sup> - 2n<sup>0</sup> | 6 | 6 |
| recursive 1 | 1 | 8n<sup>2x1</sup> - 2n<sup>1</sup> | 190 | 2,850 |
| &hellip; | &hellip; | &hellip; | &hellip; | &hellip; |
| recursive 8 | 8 | 8n<sup>2x8</sup> - 2n<sup>8</sup> | ~1.2 x 10<sup>12</sup> | ~2.3 x 10<sup>21</sup> |

## Puzzle 2


