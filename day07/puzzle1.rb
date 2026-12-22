#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/7/input to download 'input.txt'.

require './augmented_matrix'
require './row'

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = "10185, 13797" # (in 61 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = "11800, 11207" # (in 1,288 ms)

am = lines.reduce(AugmentedMatrix.new) { |acc, line| acc << Row.from(line) }

puts "Augmented Matrix (#{am.size}x#{am.size})"
puts '----------------'
puts am
puts

am.gauss_jordan!

puts 'Gauss-Jordan'
puts '------------'
puts am
puts

answer = "#{am.x(:SHOVEL).to_i}, #{am.y(:SHOVEL).to_i}"

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
