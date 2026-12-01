# [Day 01](https://adventofcode.com/2026/day/1)

## Puzzle 1

A simple histogram and pick the top three entries.

I could have also used Bash:

```bash
sort sample.txt | uniq -c | sort -rn | head -3
```

And feed the IDs to `bc`.

## Puzzle 2

Ruby sorts in ascending order by default, so I had to call `#reverse` in the
first puzzle to get the three entries with the highest count.  In second puzzle,
all I had to do was remove the call to `#reverse` to get the three entries with
the smallest count.

In the Bash solution, I'd just take out the `-r` flag.
