#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/1/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 186276 # (in 30 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 125968030 # (in 40 ms)

ids = lines
        .tally
        .sort_by(&:last) # sort by count
        .map(&:first) # Extract IDs
        .reverse
        .take(3)
        .map(&:to_i)

puts "IDs (#{ids.size})"
puts '------'
puts ids
puts

total = ids.reduce(&:*)

puts "Total: #{total}"
puts "OK" if total == ANSWER
