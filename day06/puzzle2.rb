#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/6/input to download 'input.txt'.

LINE_REGEX = /(?<node>\d+)-(?<connections>\d+(,\d+)*)/

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANCHORS = {
  '1': [11, 20],
  '2': [10, 22],
  '3': [12, 20],
}
TARGET = 7
ANSWER = [12, 22] # (in 41 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANCHORS = {
#   '1': [47, 30],
#   '2': [29, 59],
#   '3': [56, 35],
# }
# TARGET = 2026
# ANSWER = [0, 0] # (in ? ms)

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

def distance(graph, origin, destination)
  result = 0
  nodes = Set[origin]

  until nodes.include?(destination)
    nodes.merge(nodes.map { |node| graph[node] }.flatten)
    result += 1
  end

  result
end

distances = ANCHORS
  .keys
  .map(&:to_s)
  .map(&:to_i)
  .reduce({}) do |acc, anchor|
    acc[anchor] = distance graph, anchor, TARGET
    acc
  end

puts 'Distances'
puts '---------'
distances.sort.each { |(anchor, distance)| puts "#{anchor} --> #{TARGET}: #{distance}" }
puts

puts 'Equations'
puts '---------'
ANCHORS.sort.each do |(anchor, coords)|
  anchor = anchor.to_s.to_i
  distance = distances[anchor]
  puts "|x - #{coords.first}| + |y - #{coords.last}| = #{distance}"
end
puts

diamonds = ANCHORS
             .map { |anchor, (x, y)| [x, y, distances[anchor.to_s.to_i]] }
             .collect do |x, y, distance|
               (0..distance).collect do |delta|
                 [
                   [x + delta, y + (distance - delta)],
                   [x + delta, y - (distance - delta)],
                   [x - delta, y + (distance - delta)],
                   [x - delta, y - (distance - delta)],
                 ]
               end
               .flatten(1)
               .uniq
             end

puts 'Diamonds'
puts '--------'
diamonds.each { |points| puts points.map { |point| "(#{point.join(', ')})" }.join(' ') }
puts

intersection = diamonds.reduce(&:intersection)

puts "Intersection (#{intersection.size})"
puts '------------'
puts intersection.map { |point| "(#{point.join(', ')})" }.join(' ')
puts

answer = intersection.first

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
