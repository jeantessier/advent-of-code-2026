#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/7/input to download 'input.txt'.

require './engine'
require './point'

# lines = readlines
# lines = File.readlines('sample.txt', chomp: true)
# ANSWER = -1 # (in ? ms)
lines = File.readlines('input.txt', chomp: true)
ANSWER = Point.new -1, -1 # (in ? ms)

engine = Engine.new lines

until engine.resolvable_rules.empty?
  puts "*** #{engine.unresolved_rules.size} unresolved rules"
  puts "*** #{engine.resolvable_rules.size} resolvable rules: #{engine.resolvable_rules.size == 1 ? engine.resolvable_rules.first.rule : engine.resolvable_rules.map(&:name).join(' ')}"
  puts "*** #{engine.resolved_requirements.size} / #{engine.unresolved_rules_requirements.size} requirements"
  puts

  engine.resolve
end

def track(engine, name, path = [], cache = {})
  if cache[name] || engine[name]
    puts "#{"  " * path.size}[#{name}] *** Cache Hit ***"
    return
  end
  raise "Recursion!!!  #{path.join(' ')} #{name}" if path.include?(name)

  engine
    .rules
    .select { |rule| rule.name == name }
    .select { |rule| (rule.dependency_names & path).empty? }
    .each do |rule|
    puts "#{"  " * path.size}[#{name}] #{rule.rule} --> #{rule.dependency_names} #{rule.resolvable? ? 'O' : 'X'}"
    rule.dependency_names.each { |dependency| track(engine, dependency, path + [name], cache) }
    cache[name] = true
  end
end

track engine, :X

puts

answer = engine[:X]

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
