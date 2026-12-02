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

On my first attempt, I go through the program and I get an array of distances
for the current waypoint, filtered by whether the destination waypoint exists in
the remainder of the program.  I would take the waypoint with the maximum
distance and remove the first instance of that color from the remainder.  Rinse,
lathe, repeat.  I have to go to each entry in the program, and for each search
for the next;  so O(n<sup>2</sup>).

Then, I thought, I don't need to go through every waypoint;  I just need to know
how many there are of each color.  Om  my second attempt, I got a histogram and
worked from that.  If there are N `r`s, I go through them in 6xN units.  From
the last `r`, let's say the farthest next waypoint is `v` and there are M of
them.  I travel 5 units to the first `v` and then 6x(M-1) units to the last `v`.

Since we start on `r`, I can just add 1 to the `r`s in the initial histogram and
the main loop becomes:

> distance to first one (0 at first) plus 6x(X-1)

Rinse, lathe, repeat.

I go through the program (of length "n") in O(n) once to compute the histogram,
and then loop through the "m" colors in O(m<sup>2</sup>).  Since m << n, it
should be much more efficient.
