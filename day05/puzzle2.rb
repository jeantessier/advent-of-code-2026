#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/5/input to download 'input.txt'.

require './fancy_microwave'

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 35332647 # (in 223 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 42224328 # (in 363 ms)

buttons = lines.first.split

puts "Buttons (#{buttons.size})"
puts '-------'
puts buttons
puts

class Largest
  attr_reader :value

  def initialize(value = 0)
    @value = value
  end

  def <<(value)
    @value = value if value > @value
  end
end

values = Set.new
candidates = [FancyMicrowave.new(buttons, '0', 4)]

past_combos = Set.new
longest_sequence = Largest.new
most_candidates = Largest.new

until candidates.empty?
  microwave = candidates.shift

  values << microwave.display
  longest_sequence << microwave.memory.size
  most_candidates << candidates.size

  microwave
    .buttons
    .reject { |button| past_combos.include?(microwave.display + button) }
    .tap { |buttons| past_combos.merge(buttons.map { |button| microwave.display + button }) }
    .each { |button| candidates << microwave.clone.press(button) }
end

puts 'Stats'
puts '-----'
puts "longest sequence: #{longest_sequence.value}"
puts "most candidates: #{most_candidates.value}"
puts

puts "Values (#{values.size})"
puts '------'
puts values.join(', ')
puts

total = values.collect(&:to_i).sum

puts "Expected #{ANSWER} and was #{total}"
puts 'OK' if total == ANSWER
