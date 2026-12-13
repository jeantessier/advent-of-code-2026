#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/10/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample1.txt', chomp: true)
ANSWER = -1 # (in ? ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = -1 # (in ? ms)

answer = lines.size

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
