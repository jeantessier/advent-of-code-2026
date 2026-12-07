#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/7/input to download 'input.txt'.

require './engine'
require './point'

# lines = readlines
# lines = File.readlines('sample.txt', chomp: true)
# ANSWER = -1 # (in ? ms)
lines = File.readlines('input.txt', chomp: true)
ANSWER = Point.new -1, -1 # (in ? ms)

engine = Engine.new lines

answer = engine[:X]

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
