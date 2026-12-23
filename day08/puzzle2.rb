#!/usr/bin/env ruby

require './math'

# Login to https://adventofcode.com/2026/day/8/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 'edebcaac' # (in 61 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 'smbwqfsnrsmbfqnw' # (in 61 ms)

seed = lines[0].split(/: /).last
start = lines[1].split(/: /).last.to_i + 100_000_000_000_000
length = lines[2].split(/: /).last.to_i

(start...(start + length)).each do |pos|
  puts "#{pos} --> #{Math.character_at_pos pos, seed}"
end

puts

answer = (start...(start + length)).map { |pos| Math.character_at_pos pos, seed }.join

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
