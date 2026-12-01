#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/1/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 186276 # (in 30 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 125968030 # (in 40 ms)

ids = lines
          .map(&:to_i)
          .reduce(Hash.new(0)) { |acc, key| acc[key] += 1; acc }
          .sort_by { | pair | pair[1] } # sort by count
          .reverse
          .map { | pair | pair[0] } # Extract IDs
          .take(3)

puts "IDs (#{ids.size})"
puts '------'
puts ids
puts

total = ids.reduce(&:*)

puts "Total: #{total}"
puts "OK" if total == ANSWER
