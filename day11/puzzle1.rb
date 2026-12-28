#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/11/input to download 'input.txt'.

# lines = readlines
# lines = File.readlines('sample.txt', chomp: true)
# ANSWER = 3545 # (in 33 ms)
lines = File.readlines('input.txt', chomp: true)
ANSWER = 17278216 # (in 39 ms)

acc = 2026

answer = eval lines.join(';')

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
