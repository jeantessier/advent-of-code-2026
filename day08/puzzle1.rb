#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/8/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 'dceacbed' # (in 52 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 'swnsfqwnmbfqwrwn' # (in 54 ms)

seed = lines[0].split(/: /).last
start = lines[1].split(/: /).last.to_i
length = lines[2].split(/: /).last.to_i

string = seed
n = 1

while string.size < start + length
  string += string[(n-1)...(2*n - 1)].reverse
  puts "[#{n}] #{string}"
  n += 1
end

puts

answer = string[(start-1)...(start-1 + length)]

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
