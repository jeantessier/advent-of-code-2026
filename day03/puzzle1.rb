#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/3/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = -1 # (in ? ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = -1 # (in ? ms)

total = lines.length

puts "Total: #{total}"
puts "OK" if total == ANSWER
