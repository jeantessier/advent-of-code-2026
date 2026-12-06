#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/6/input to download 'input.txt'.

require './graph'

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 6 # (in 49 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 538 # (in 207 ms)

graph = Graph.new lines

puts "Graph (#{graph.size})"
puts '-----'
puts graph
puts

puts "Corners (#{graph.corners.size})"
puts '-------'
puts graph.corners.sort
puts

puts "Centers (#{graph.centers.size})"
puts '-------'
puts graph.centers.sort.join(', ')
puts

answer = graph.centers.first.to_i

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
