#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/2/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample1_1.txt', chomp: true)
ANSWER = 16 # (in 44 ms)
# lines = File.readlines('sample1_2.txt', chomp: true)
# ANSWER = 11 # (in ? ms)
# lines = File.readlines('sample1_3.txt', chomp: true)
# ANSWER = 30 # (in ? ms)
# lines = File.readlines('sample1_4.txt', chomp: true)
# ANSWER = 35 # (in ? ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 3798 # (in 56 ms)

DISTANCES = {
  r: { r: 6, o: 1, y: 2, g: 3, b: 4, v: 5 },
  o: { r: 5, o: 6, y: 1, g: 2, b: 3, v: 4 },
  y: { r: 4, o: 5, y: 6, g: 1, b: 2, v: 3 },
  g: { r: 3, o: 4, y: 5, g: 6, b: 1, v: 2 },
  b: { r: 2, o: 3, y: 4, g: 5, b: 6, v: 1 },
  v: { r: 1, o: 2, y: 3, g: 4, b: 5, v: 6 },
}

current_waypoint = :r

distances = lines
              .first
              .chars
              .map(&:to_sym)
              .map do | next_waypoint |
                distance = DISTANCES[current_waypoint][next_waypoint]
                current_waypoint = next_waypoint
                distance
              end

puts "Distances (#{distances.length})"
puts '---------'
puts distances.join(", ")

total = distances.sum

puts "Total: #{total}"
puts "OK" if total == ANSWER
