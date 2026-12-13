#!/usr/bin/env ruby

require './region'
require './robot'

# Login to https://adventofcode.com/2026/day/10/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 48384 # (in 52 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 39267072000 # (in 209 ms)

groups_of_lines = [[]]

lines.each do |line|
  if line.empty?
    groups_of_lines << []
  else
    groups_of_lines.last << line
  end
end

puts "Groups of Lines: #{groups_of_lines.size}"
puts '---------------'
groups_of_lines.each do |group|
  puts group
  puts '---------------'
end
puts

regions = groups_of_lines.map { |group| Region.new group }

puts "Regions: #{regions.size}"
puts '-------'
regions.each do |region|
  region.print
  puts "-----   #{region.safe? ? '' : 'NOT '}SAFE   -----"
end
puts

robot_distances = regions
                    .map(&:robots)
                    .map { |robots| robots.map(&:shortest_distance_to_shelter) }

puts "Robot Distances (#{robot_distances.size})"
puts '---------------'
puts robot_distances.map { |distances| "#{distances.join(' + ')} = #{distances.sum}" }
puts

answer = robot_distances
           .map(&:sum)
           .reduce(&:*)

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
