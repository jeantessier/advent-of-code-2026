# [Day 04](https://adventofcode.com/2026/day/4)

## Puzzle 1

I built a class to simulate the fancy microwave.  It uses regex to parse the
digits from the buttons.  It maintains a display as a `String` and converts it
to `Integer` when it needs to do arithmetic.  `[bksp]` is just integer division
by 10.  I can clone an instance, complete with its display, its buttons, and the
memory of buttons pressed so far.

I start at level 0 (0 buttons pressed) with a single microwave and an empty
memory.

At each new level, I take the previous level, clone its microwaves and press all
the buttons, one per clone.  If there are `n` buttons, the size of each level
is:

| level | size | sample `n = 6` | input `n = 9` |
|:-----:|:----:|:-------------:|:-------------:|
| 0 | n<sup>0</sup> | 6<sup>0</sup> = 1 | 9<sup>0</sup> = 1 |
| 1 | n<sup>1</sup> | 6<sup>1</sup> = 6 | 9<sup>1</sup> = 9 |
| 2 | n<sup>2</sup> | 6<sup>2</sup> = 36 | 9<sup>2</sup> = 81 |
| 3 | n<sup>3</sup> | 6<sup>3</sup> = 216 | 6<sup>3</sup> = 729 |

I can collect all the microwaves across all the levels with `Array#flatten`, get
all unique display values with `Enumerable#uniq`, convert them to integers with
`.map(&:to_i)`, and add them up with `Enumerable#sum`.

## Puzzle 2



