#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/7/input to download 'input.txt'.

require './point'

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = Point.new 10185, 13797 # (in 50 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = Point.new 11800, 11207 # (in 50 ms)

COORD_REGEX = /(?<name>\w+) is at (?<x>\d+),(?<y>\d+)/
MOVE_REGEX = /(?<name>\w+) is (?<x>[+-]\d+),(?<y>[+-]\d+) from (?<other>\w+)/
BETWEEN_REGEX = /(?<name>\w+) is between (?<loc1>\w+) and (?<loc2>\w+)/

engine = lines
  .reduce({}) do |acc, line|
    case
    when match = line.match(COORD_REGEX) then acc[match[:name].to_sym] = -> { Point.new(match[:x].to_i, match[:y].to_i) }
    when match = line.match(MOVE_REGEX) then acc[match[:name].to_sym] = -> { acc[match[:other].to_sym].call + Point.new(match[:x].to_i, match[:y].to_i) }
    when match = line.match(BETWEEN_REGEX) then acc[match[:name].to_sym] = -> { (acc[match[:loc1].to_sym].call + acc[match[:loc2].to_sym].call) / 2 }
    end
    acc
  end

answer = engine[:SHOVEL].call

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
