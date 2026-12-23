# [Day 08](https://adventofcode.com/2026/day/8)

## Puzzle 1

Very straightforward.  Ruby's string slices and `String#reverse` came in very
handy.  The problem description indexes strings starting at `1`, whereas Ruby
uses `0`.  It makes the code a tiny bit more obfuscated, with a bunch of `-1`s
sprinkled in.

## Puzzle 2

I cannot continually copy gigabyte-long strings.  The end result is composed of
letters in the `seed`, so there might be something with only keeping a bunch of
indices in a fixed sized array, removing them when they get pushed out by new
arrivals.  I would still need to deal with back-and-forth traversals and modulo
the length of the `seed`.

Too much math of one evening.

### A Few Days Later

I took a hint from a
[post on Reddit](https://www.reddit.com/r/adventofcode/comments/1yftwup/2026_day_8_part_2_a_request_for_a_hint/)
to look for which step generated the character at a given position.  Then,
continue recursively until you reach a position in step 0, the `seed`.

To find the step that generated a given position, I need to count how many
characters were added.  Each step _i_ adds _i_ characters.  The &Sigma;_i_ from
1 to _n_ is (n<sup>2</sup> + n) / 2.  If I have the sum and I want to find _n_,
I have to use the
[quadratic formula](https://en.wikipedia.org/wiki/Quadratic_formula).  I have to
make small adjustments for the `seed`, so I wrote some tests to make sure I got
it right.

Step _n_ reads positions _n_.._2n-1_ in the string and puts them in reverse
order.  With a little bit of simple arithmetic, I can get from an initial
position _p_ to its equivalent position _p'_ in the step it came from.  From
_p'_, I can compute _p"_ and so on, until I get a _p&deg;_ in the `seed`.
Because I compute a square root at each step, I quickly get to step 0 even when
I start from position `100_000_000_001_646`.  It takes **61ms** to get all 16
characters.  My script even computes them twice: once to render in the output
and once more to build the answer.

## Tests

I wrote some tests to help me nail down the logic.  You can run them with:

```bash
./bin/rspec specs
```

Or see the full list of tests with:

```bash
./bin/rspec --format documentation specs
```

> You may need to install RSpec with:
>
> ```bash
> bundle install
> bundle binstubs --all
> ```
