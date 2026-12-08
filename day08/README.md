# [Day 08](https://adventofcode.com/2026/day/8)

## Puzzle 1

Very straightforward.  Ruby's string slices and `String#reverse` came in very
handy.  The problem description indexes strings starting at `1`, whereas Ruby
uses `0`.  It makes the code a tiny bit more obfuscated, with a bunch of `-1`s
sprinkled in.

## Puzzle 2

I cannot continually copy gigabyte-long strings.  The end result is composed of
letters in the seed, so there might be something with only keeping a bunch of
indices in a fixed sized array, removing them when they get pushed out by new
arrivals.  I would still need to deal with back-and-forth traversals and modulo
the length of the seed.

Too much math of one evening.
