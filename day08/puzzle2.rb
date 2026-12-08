#!/usr/bin/env ruby

require 'time'

# Login to https://adventofcode.com/2026/day/8/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 'edebcaac' # (in 52 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = '' # (in ? ms)

seed = lines[0].split(/: /).last
start = lines[1].split(/: /).last.to_i + 100_000_000_000_000
length = lines[2].split(/: /).last.to_i

string = seed
n = 1

while string.size < start + length
  string += string[(n-1)...(2*n - 1)].reverse
  puts "#{Time.now} [#{n}] #{string[-20..-1]}" if n % 1_000 == 0
  n += 1
end

puts

answer = string[(start-1)...(start-1 + length)]

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
