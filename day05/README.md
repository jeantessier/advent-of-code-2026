# [Day 05](https://adventofcode.com/2026/day/5)

## Puzzle 1

I built a class to simulate the fancy microwave.  It uses regex to parse the
digits from the buttons.  It maintains a display as a `String` and converts it
to `Integer` when it needs to do arithmetic.  `[bksp]` is just integer division
by 10.  I can clone an instance, complete with its display, its buttons, and the
memory of buttons pressed so far.

I start at level 0 (0 buttons pressed) with a single microwave and an empty
memory.

At each new level, I take the previous level, clone its microwaves and press all
the buttons, one per clone.  If there are _n_ buttons, the size of each level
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

Exhaustive search for all possible sequences that yield distinct values.  I
expect some of these sequences to get pretty long, so my discrete levels from
Puzzle 1 won't cut it.

My first attempt was to do depth-first traversal of the solution space using
recursion.  I used a set to track what I had seen so far, so I wouldn't get into
an infinite loop like:

```
[9][bksp][9][bksp][9][bksp]...
```

It worked fine for displays of sizes 1, 2, and 3.  But size 4 gave me a stack
overflow error.

So I switched to breadth-first using an evolving list of candidates.  In the
process, I tracked the size of the candidate pool and the longest sequence of
key presses.

A display of size _n_ can display a total of 10<sup>n</sup> - 1 numbers.  Their
sum is given by ( n<sup>2</sup> - n ) / 2.  This provides a ceiling for the
answer.

### Stats For the Sample

| size | # | total | max | longest | most |
|:----:|--:|------:|----:|--------:|-----:|
| 1 | 5 | 16 | 45 | 5 | 10 |
| 2 | 88 | 3,980 | 4,950 | 10 | 129 |
| 3 | 843 | 377,867 | 499,500 | 14 | 1,233 |
| 4 | 8,040 | 35,332,647 | 49,995,000 | 16 | 12,132 |

### Stats For the Input

| size | # | total | max | longest | most |
|:----:|--:|------:|----:|--------:|-----:|
| 1 | 8 | 33 | 45 | 4 | 30 |
| 2 | 90 | 4,236 | 4,950 | 9 | 325 |
| 3 | 911 | 436,076 | 499,500 | 10 | 2,960 |
| 4 | 8,890 | 35,332,647 | 49,995,000 | 12 | 27,100 |
