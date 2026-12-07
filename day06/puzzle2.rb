#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/6/input to download 'input.txt'.

require './graph'

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANCHORS = {
  1 => [11, 20],
  2 => [10, 22],
  3 => [12, 20],
}
TARGET = 7
ANSWER = [12, 22] # (in 56 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANCHORS = {
#   1 => [47, 30],
#   2 => [29, 59],
#   3 => [56, 35],
# }
# TARGET = 2026
# ANSWER = [41, 52] # (in 258 ms)

graph = Graph.new lines

center = graph.centers.first

puts 'Center'
puts '------'
puts "#{center} (#{graph.distance(center, TARGET)} from target)"
puts

puts "Anchors (#{ANCHORS.size})"
puts '-------'
ANCHORS.sort.each do |anchor, coord|
  puts "#{anchor} (#{graph.distance(anchor, TARGET)} from target, #{graph.distance(anchor, center)} from center) --> (#{coord.join(', ')})"
end
puts

corner_candidates = graph.corners.reduce({}) do |acc, corner|
  acc[corner] = graph.triangulate(ANCHORS, corner)
  acc
end

all_candidates = corner_candidates.values.flatten(1)
adjacent_corners_distance = graph.corner_distances.min

corners = corner_candidates.reduce({}) do |acc, (corner, coordinates)|
  acc[corner] = coordinates.find do |point|
    all_candidates.any? { |other| point.first == other.first && (point.last - other.last).abs == adjacent_corners_distance } &&
      all_candidates.any? { |other| point.last == other.last && (point.first - other.first).abs == adjacent_corners_distance }
  end
  acc
end

puts "Corners (#{corner_candidates.size})"
puts '-------'
corners.sort.each do |corner, coord|
  puts "#{corner} (#{graph.distance(corner, TARGET)} from target, #{graph.distance(corner, center)} from center) --> (#{coord.join(', ')})"
end
puts

target_coordinates = graph.triangulate(corners, TARGET)

puts "Target Coordinates (#{target_coordinates.size})"
puts '------------------'
puts target_coordinates.map { |point| "(#{point.join(', ')})" }.join(' ')
puts

answer = target_coordinates.first

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
