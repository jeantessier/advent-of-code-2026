# [Day 02](https://adventofcode.com/2026/day/2)

## Puzzle 1

I hard-coded the distances between any pair of waypoints in a map of maps.  I
then walk the program from a starting point of `r` and lookup the distance
between the current location and the next waypoint in the map of maps.

I could have built the map of maps programmatically, but since there are only
six types of waypoints, it was just as quick to hard-code it.

I could have computed the distance dynamically at each waypoint.  I could have
zipped the program with itself, getting pairs of waypoints, and computed the
distance for each pair.

```ruby
pairs = []

File.readlines('input.txt', chomp: true)
  .first
  .chars
  .reduce("r") do | current_waypoint, next_waypoint |
    pairs << [ current_waypoint, next_waypoint ]
    next_waypoint
  end

MASTER = "roygbvroygbv"

puts pairs
  .map do |pair|
    i1 = MASTER.index(pair.first)
    i2 = MASTER.index(pair.last, i1 + 1)
    i2 - i1
  end
  .sum
```

No need for a map of maps, but I end up re-calculating the same distances over
and over.  I guess I could have cached them.

## Puzzle 2

As I traverse the program, I get an array of distances for the current waypoint,
filtered by whether the destination waypoint exists in the remainder of the
program.  Take the maximum distance and remove the first instance of that color
from the remainder.  Rinse, lathe, repeat.
