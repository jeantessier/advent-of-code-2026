#!/usr/bin/env ruby

require './region'
require './robot'

# Login to https://adventofcode.com/2026/day/10/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 21 * 16 * 34 # (in ? ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = -1 # (in ? ms)

groups_of_lines = [[]]

lines.each do |line|
  if line.empty?
    groups_of_lines << []
  else
    groups_of_lines.last << line
  end
end

puts "Groups of Lines (#{groups_of_lines.size})"
puts '---------------'
groups_of_lines.each do |group|
  puts group
  puts '---------------'
end
puts

regions = groups_of_lines.map { |group| Region.new group }

puts "Regions (#{regions.size})"
puts '-------'
regions.each do |region|
  region.print
  puts "-----   #{region.safe? ? '' : 'NOT '}SAFE   -----"
end
puts

# test = regions.first.find_broadcast
# puts "test: #{test}"
# $stdin.gets

broadcast_lengths = regions.map(&:find_broadcast)

puts "Broadcast Lengths (#{broadcast_lengths.size})"
puts '-----------------'
puts broadcast_lengths.join(' * ')
puts

answer = broadcast_lengths.reduce(&:*)

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
