#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/6/input to download 'input.txt'.

LINE_REGEX = /(?<node>\d+)-(?<connections>\d+(,\d+)*)/

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 6 # (in 49 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 538 # (in 207 ms)

graph = lines
  .map { |line| line.match LINE_REGEX }
  .compact
  .reduce(Hash.new { |h, k| h[k] = Array.new }) do |acc, match|
    match[:connections]
      .split(',')
      .map(&:to_i)
      .each do |connection|
        acc[match[:node].to_i] << connection
        acc[connection] << match[:node].to_i
      end
    acc
  end

puts "Graph (#{graph.size})"
puts '-----'
puts graph.sort.map { |node, connections| "#{node} --> #{connections.sort.join(', ')}" }
puts

histo = graph.reduce(Hash.new { |h, k| h[k] = Array.new }) do |acc, (node, connections)|
  acc[connections.size] << node
  acc
end

puts "Histo (#{histo.size})"
puts '-----'
histo
  .sort
  .each { |count, nodes| puts "#{count} --> #{nodes.sort.join(', ')}" }
puts

corners = histo[2]

puts "Corners (#{corners.size})"
puts '-------'
puts corners.sort
puts

def distance(graph, origin, destination)
  result = 0
  nodes = Set[origin]

  until nodes.include?(destination)
    nodes.merge(nodes.map { |node| graph[node] }.flatten)
    result += 1
  end

  result
end

corner_distances = corners
                     .combination(2)
                     .map { |pair| distance graph, *pair }

max_distance = corner_distances.max
distance_to_center = max_distance / 2

puts 'Corner Distances'
puts '----------------'
puts "all: #{corner_distances.sort.join(', ')}"
puts "max: #{max_distance}"
puts "to center: #{distance_to_center}"
puts

def all_nodes_within_distance_from(graph, node, max_distance)
  result = Set[node]
  distance = 0

  while distance < max_distance
    result.merge(result.map { |node| graph[node] }.flatten)
    distance += 1
  end

  result
end

all_nodes_from_corners = corners
  .reduce({}) do |acc, corner|
    acc[corner] = all_nodes_within_distance_from graph, corner, distance_to_center
    acc
  end

puts 'All Nodes From Corners'
puts '----------------------'
all_nodes_from_corners.each do |corner, nodes|
  puts "#{corner}: #{nodes.sort.join(', ')}"
end
puts

intersection = all_nodes_from_corners
                 .values
                 .reduce { |acc, nodes| acc.intersection(nodes) }

puts 'Intersection'
puts '------------'
puts intersection.sort.join(', ')
puts

total = intersection.first.to_i

puts "Expected #{ANSWER} and was #{total}"
puts 'OK' if total == ANSWER
