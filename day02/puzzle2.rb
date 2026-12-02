#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/2/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample2_1.txt', chomp: true)
ANSWER = 32 # (in 49 ms)
# lines = File.readlines('sample2_2.txt', chomp: true)
# ANSWER = 33 # (in 52 ms)
# lines = File.readlines('sample2_3.txt', chomp: true)
# ANSWER = 55 # (in 55 ms)
# lines = File.readlines('sample2_4.txt', chomp: true)
# ANSWER = 103 # (in 54 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 6313 # (in 47 ms)

DISTANCES = {
  r: { r: 6, o: 1, y: 2, g: 3, b: 4, v: 5 },
  o: { r: 5, o: 6, y: 1, g: 2, b: 3, v: 4 },
  y: { r: 4, o: 5, y: 6, g: 1, b: 2, v: 3 },
  g: { r: 3, o: 4, y: 5, g: 6, b: 1, v: 2 },
  b: { r: 2, o: 3, y: 4, g: 5, b: 6, v: 1 },
  v: { r: 1, o: 2, y: 3, g: 4, b: 5, v: 6 },
}

histo = lines
          .first
          .chars
          .tally
          .transform_keys(&:to_sym)

puts "Histogram (#{histo.length})"
puts '---------'
puts histo
puts

current_waypoint = :r
histo[current_waypoint] += 1

distances = []

until histo.empty?
  puts "current waypoint: #{current_waypoint} #{histo[current_waypoint]}"

  count = histo.delete(current_waypoint) - 1

  distances << count * DISTANCES[current_waypoint][current_waypoint]

  next_waypoint = DISTANCES[current_waypoint]
                    .select { | key | histo.include?(key) }
                    .max_by(&:last)

  current_waypoint = next_waypoint.first if next_waypoint
  distances << next_waypoint.last if next_waypoint

  puts "distances: #{distances.join(", ")}"
  puts '----'
end

puts "Distances (#{distances.length})"
puts '---------'
puts distances.join(", ")
puts

total = distances.sum

puts "Total: #{total}"
puts "OK" if total == ANSWER
