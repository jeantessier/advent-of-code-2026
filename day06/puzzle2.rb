#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/6/input to download 'input.txt'.

require './graph'

# lines = readlines
# lines = File.readlines('sample.txt', chomp: true)
# ANCHORS = {
#   1 => [11, 20],
#   2 => [10, 22],
#   3 => [12, 20],
# }
# TARGET = 7
# ANSWER = [12, 22] # (in 41 ms)
lines = File.readlines('input.txt', chomp: true)
ANCHORS = {
  1 => [47, 30],
  2 => [29, 59],
  3 => [56, 35],
}
TARGET = 2026
ANSWER = [0, 0] # (in ? ms)

graph = Graph.new lines

puts "Graph (#{graph.size})"
puts '-----'
puts graph
puts

puts "Corners (#{graph.corners.size})"
puts '-------'
puts graph.corners.sort
puts

corner_distances = graph.corners
                        .combination(2)
                        .map { |pair| graph.distance *pair }

side_length = corner_distances.min

puts 'Corner Distances'
puts '----------------'
puts "all: #{corner_distances.sort.join(', ')}"
puts "side length: #{side_length}"
puts

corner_coordinates = graph.corners.map { |corner| graph.triangulate(ANCHORS, side_length, corner) }

puts "Corner Coordinates (#{corner_coordinates.size})"
puts '------------------'
corner_coordinates.each { |points| puts points.map { |point| "(#{point.join(', ')})" }.join(' ') }
puts

x_range = (corner_coordinates.flatten(1).map(&:first).min)..(corner_coordinates.flatten(1).map(&:first).max)
y_range = (corner_coordinates.flatten(1).map(&:last).min)..(corner_coordinates.flatten(1).map(&:last).max)

puts "Ranges"
puts '------'
puts "X range: #{x_range} (#{x_range.size})"
puts "Y range: #{y_range} (#{y_range.size})"
puts

intersection = graph.triangulate(ANCHORS, side_length, TARGET, x_range, y_range)

puts "Intersection (#{intersection.size})"
puts '------------'
puts intersection.map { |point| "(#{point.join(', ')})" }.join(' ')
puts

answer = intersection.first

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
