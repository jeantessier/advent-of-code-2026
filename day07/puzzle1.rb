#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/7/input to download 'input.txt'.

require './engine'
require './point'

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = Point.new 10185, 13797 # (in 50 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = Point.new 11800, 11207 # (in 50 ms)

engine = Engine.new lines

until engine.resolvable_rules.empty?
  puts "*** #{engine.unresolved_rules.size} unresolved rules"
  puts "*** #{engine.resolvable_rules.size} resolvable rules: #{engine.resolvable_rules.size == 1 ? engine.resolvable_rules.first.rule : engine.resolvable_rules.map(&:name).join(' ')}"
  puts "*** #{engine.resolved_requirements.size} / #{engine.unresolved_rules_requirements.size} requirements"
  puts

  engine.resolve
end

answer = engine[:SHOVEL]

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
