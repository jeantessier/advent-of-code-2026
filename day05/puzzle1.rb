#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/4/input to download 'input.txt'.

require './fancy_microwave'

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 4268 # (in 38 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 14845 # (in 58 ms)

buttons = lines.first.split

puts "Buttons (#{buttons.size})"
puts '-------'
puts buttons
puts

levels = [
  [FancyMicrowave.new('0', buttons)],
]

puts "Level 0 (#{levels.last.size})"
puts '-------'
puts levels.last
puts

3.times do |i|
  levels << levels
              .last
              .collect { |microwave| microwave.buttons.collect { |button| microwave.clone.press button } }
              .flatten

  puts "Level #{i + 1} (#{levels.last.size})"
  puts '-------'
  puts levels.last
  puts
end

values = levels
           .flatten
           .collect(&:display)
           .uniq

puts "Values (#{values.size})"
puts '------'
puts values.join(', ')
puts

total = values.collect(&:to_i).sum

puts "Expected #{ANSWER} and was #{total}"
puts 'OK' if total == ANSWER
