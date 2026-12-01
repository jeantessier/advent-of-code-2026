# [Day 01](https://adventofcode.com/2026/day/1)

## Puzzle 1

A simple histogram and pick the top three entries.

I could have also used Bash:

```bash
sort sample.txt | uniq -c | sort -rn | head -3
```

And feed the IDs to `bc`.

## Puzzle 2


