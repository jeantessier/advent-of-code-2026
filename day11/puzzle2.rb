#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/11/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 40 # (in 36 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 129567849907352 # (in 484 ms)

item_number = 2026

ADD_REGEX = /^acc = acc \+ (?<value>\S+)$/
ADD_GREATER_THAN_REGEX = /^acc = acc \+ (?<value>\S+) if acc > (?<boundary>\S+)$/
ADD_LESSER_THAN_REGEX = /^acc = acc \+ (?<value>\S+) if acc < (?<boundary>\S+)$/
SUBTRACT_REGEX = /^acc = (?<value>\S+) - acc$/
SUBTRACT_GREATER_THAN_REGEX = /^acc = (?<value>\S+) - acc if acc > (?<boundary>\S+)$/
SUBTRACT_LESSER_THAN_REGEX = /^acc = (?<value>\S+) - acc if acc < (?<boundary>\S+)$/

def add(ranges, value, boundaries = nil..nil)
  ranges.map do |range|
    v1 = range.min - value
    v2 = range.max - value
    bound(range_for(v1, v2), boundaries)
  end
end

def subtract(ranges, value, boundaries = nil..nil)
  ranges.map do |range|
    v1 = value - range.min
    v2 = value - range.max
    bound(range_for(v1, v2), boundaries)
  end
end

def range_for(v1, v2) = v1 < v2 ? v1..v2 : v2..v1

def bound(range, boundaries)
  if boundaries.cover? range
    range
  elsif boundaries.overlap? range
    boundaries.include?(range.begin) ? Range.new(range.begin, boundaries.end) : Range.new(boundaries.begin, range.end)
  else
    nil
  end
end

def combine(*ranges)
  ranges
    .flatten
    .compact
    .sort { |a, b| a.begin != b.begin ? a.begin <=> b.begin : b.end <=> a.end }
    .reduce([]) do |acc, range|
      if acc.empty?
        acc << range
      else
        last = acc.pop
        if last.cover? range
          acc << last
        elsif last.overlap? range
          acc << Range.new(last.begin, [last.end, range.end].max)
        elsif last.end + 1 == range.begin
          acc << Range.new(last.begin, range.end)
        else
          acc << last
          acc << range
        end
      end
      acc
    end
end

def process(ranges, line)
  case

  when match = line.match(ADD_REGEX)
    value = match[:value].to_i
    combine(add(ranges, value))

  when match = line.match(ADD_GREATER_THAN_REGEX)
    value = match[:value].to_i
    boundary = match[:boundary].to_i
    combine(
      add(ranges, 0, ..boundary),
      add(ranges, value, ((boundary + 1)..)),
    )

  when match = line.match(ADD_LESSER_THAN_REGEX)
    value = match[:value].to_i
    boundary = match[:boundary].to_i
    combine(
      add(ranges, 0, boundary..),
      add(ranges, value, (..(match[:boundary].to_i - 1))),
    )

  when match = line.match(SUBTRACT_REGEX)
    value = match[:value].to_i
    combine(subtract(ranges, value))

  when match = line.match(SUBTRACT_GREATER_THAN_REGEX)
    value = match[:value].to_i
    boundary = match[:boundary].to_i
    combine(
      add(ranges, 0, ..boundary),
      subtract(ranges, value, ((boundary + 1)..)),
    )

  when match = line.match(SUBTRACT_LESSER_THAN_REGEX)
    value = match[:value].to_i
    boundary = match[:boundary].to_i
    combine(
      add(ranges, 0, boundary..),
      subtract(ranges, value, (..(match[:boundary].to_i - 1))),
    )

  else
    raise "Unknown instruction: #{line}"

  end
end

location_ids = lines
                 .reverse
                 .reduce([item_number..item_number]) do |location_id_ranges, line|
                   process(location_id_ranges, line).flatten
                 end

puts

puts "Location IDs (#{location_ids.size})"
puts '------------'
# puts location_ids.join(', ')
puts

answer = location_ids.map(&:size).sum

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
