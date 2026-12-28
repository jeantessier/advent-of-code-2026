# [Day 11](https://adventofcode.com/2026/day/11)

## Puzzle 1

The input code is valid Ruby, so I just pass it to `#eval`.

## Puzzle 2

Play the instructions in reverse, starting from the desired output `2026`.

First attempt: when there is an `if`, return the two values that could yield the
desired response.  With each `if`, I double the number of possible values.  At
the end, I run each candidate response through the program again to verify that
it is indeed a valid response.  Runs reasonably fast on the sample, exhausts the
computer's memory on the input.

I figured I'd have to track ranges of values instead.  There are too many
individual values to track.

Second attempt: each range can potentially come from two sources when there is
an `if` instruction.  It took me a while to get the logic sorted out, between
additions and subtractions, between `<` and '>' conditions.  Then, I had to work
on processing ranges, calculate boundaries when there is an `if`, and combine
adjoining or overlapping ranges together to save memory.  It runs in **484ms**.
