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

corner_coordinates = graph.corners.map { |corner| graph.triangulate(ANCHORS, corner) }

puts "Corner Coordinates (#{corner_coordinates.size})"
puts '------------------'
corner_coordinates.each { |points| puts "#{points.map { |point| "(#{point.join(', ')})" }.join(' ') } [#{points.size}]" }
puts

puts "Centers (#{graph.centers.size})"
puts '-------'
puts graph.centers.sort
puts

center_coordinates = graph.centers.map { |center| graph.triangulate(ANCHORS, center) }

puts "Center Coordinates (#{center_coordinates.size})"
puts '------------------'
center_coordinates.each { |points| puts "#{points.map { |point| "(#{point.join(', ')})" }.join(' ') } [#{points.size}]" }
puts

target_coordinates = graph.triangulate(ANCHORS, TARGET)

puts "Target Coordinates (#{target_coordinates.size})"
puts '------------------'
puts target_coordinates.map { |point| "(#{point.join(', ')})" }.join(' ')
puts

answer = target_coordinates.first

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
