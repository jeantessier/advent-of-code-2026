#!/usr/bin/env ruby

require 'time'

require './region'
require './robot'

# Login to https://adventofcode.com/2026/day/10/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
KNOWN_SOLUTIONS = %w[
  RRRRDLLLLDDDDRRUURRDD
  DDRRRRDDLLDRDRRR
  RRRLDLLDDDDRRDDRRRRUULLLUURRRRDDDD
]
ANSWER = 21 * 16 * 34 # (in 27,216 ms)
# lines = File.readlines('input.txt', chomp: true)
# KNOWN_SOLUTIONS = %w[
# ]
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

# test = regions.first.find_broadcast 'RRRRDLLLLDDDDRRUURRDD'
# # test = regions.last.find_broadcast 'RRRLDLLDDDDRRDDRRRRUULLLUURRRRDDDD'
# puts "test: #{test}"
# $stdin.gets

def with_timing(label)
  puts "Starting #{label}"
  start = Time.now
  yield
ensure
  stop = Time.now
  message = label ? "#{label} timing" : 'timing'
  puts "#{message}: #{stop - start}"
end

broadcasts = regions.map.with_index { |region, idx| with_timing("Region #{idx + 1}") { region.find_broadcast KNOWN_SOLUTIONS[idx] } }
puts

puts "Broadcasts (#{broadcasts.size})"
puts '----------'
broadcasts.each { |broadcast| puts "#{broadcast} (#{broadcast.size})" }
puts

broadcast_lengths = broadcasts.map(&:size)

puts "Answer"
puts '------'
puts broadcast_lengths.join(' * ')
puts

answer = broadcast_lengths.reduce(&:*)

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
