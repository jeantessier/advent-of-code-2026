#!/usr/bin/env ruby

require './coord'
require './trace'

# Login to https://adventofcode.com/2026/day/9/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample1.txt', chomp: true)
ANSWER = 290_521 # (in 72 ms)
# lines = File.readlines('sample2.txt', chomp: true)
# ANSWER = 50_104 # (in 75 ms)
# lines = File.readlines('sample3.txt', chomp: true)
# ANSWER = 1_853_455 # (in 80 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 8_071_106_047 # (in 630 ms)

CHARACTER_MAP = {
  '|' => Trace::TOP_BOTTOM,
  '-' => Trace::LEFT_RIGHT,
  'F' => Trace::BOTTOM_RIGHT,
  '7' => Trace::LEFT_BOTTOM,
  'L' => Trace::TOP_RIGHT,
  'J' => Trace::TOP_LEFT,
  '#' => Trace::OBSTRUCTION,
  '.' => Trace::BROKEN,
}

# Renders the map (on *STDOUT* by default)
def print_map(map, out = $stdout)
  map.each do |row|
    out.puts row.join
  end
end

map = lines.map do |row|
  row.chars.map do |cell|
    CHARACTER_MAP[cell]
  end
end

puts 'Map'
puts '---'
print_map(map)
puts

has_changed = true

while has_changed
  has_changed = false

  map.each.with_index do |row, x|
    row.each.with_index do |cell, y|
      next unless cell == Trace::BROKEN

      trace = Trace.new(Coord.for(map, x, y))

      if trace.connection_number == 2
        if trace.connected_to_top?
          map[x][y] = Trace::TOP_RIGHT if trace.connected_to_right?
          map[x][y] = Trace::TOP_BOTTOM if trace.connected_to_bottom?
          map[x][y] = Trace::TOP_LEFT if trace.connected_to_left?
        elsif trace.connected_to_left?
          map[x][y] = Trace::TOP_LEFT if trace.connected_to_top?
          map[x][y] = Trace::LEFT_RIGHT if trace.connected_to_right?
          map[x][y] = Trace::LEFT_BOTTOM if trace.connected_to_bottom?
        elsif trace.connected_to_bottom?
          map[x][y] = Trace::BOTTOM_RIGHT if trace.connected_to_right?
          map[x][y] = Trace::TOP_BOTTOM if trace.connected_to_top?
          map[x][y] = Trace::LEFT_BOTTOM if trace.connected_to_left?
        elsif trace.connected_to_right?
          map[x][y] = Trace::TOP_RIGHT if trace.connected_to_top?
          map[x][y] = Trace::LEFT_RIGHT if trace.connected_to_left?
          map[x][y] = Trace::BOTTOM_RIGHT if trace.connected_to_bottom?
        end
      end

      if map[x][y] == Trace::BROKEN && trace.connection_potential == 2
        if trace.can_connect_to_top?
          map[x][y] = Trace::TOP_RIGHT if trace.can_connect_to_right?
          map[x][y] = Trace::TOP_BOTTOM if trace.can_connect_to_bottom?
          map[x][y] = Trace::TOP_LEFT if trace.can_connect_to_left?
        elsif trace.can_connect_to_left?
          map[x][y] = Trace::TOP_LEFT if trace.can_connect_to_top?
          map[x][y] = Trace::LEFT_RIGHT if trace.can_connect_to_right?
          map[x][y] = Trace::LEFT_BOTTOM if trace.can_connect_to_bottom?
        elsif trace.can_connect_to_bottom?
          map[x][y] = Trace::BOTTOM_RIGHT if trace.can_connect_to_right?
          map[x][y] = Trace::TOP_BOTTOM if trace.can_connect_to_top?
          map[x][y] = Trace::LEFT_BOTTOM if trace.can_connect_to_left?
        elsif trace.can_connect_to_right?
          map[x][y] = Trace::TOP_RIGHT if trace.can_connect_to_top?
          map[x][y] = Trace::LEFT_RIGHT if trace.can_connect_to_left?
          map[x][y] = Trace::BOTTOM_RIGHT if trace.can_connect_to_bottom?
        end
      end

      old_cell = cell
      new_cell = map[x][y]

      has_changed ||= old_cell != new_cell
    end
  end

  puts 'Intermediary Map'
  puts '----------------'
  print_map(map)
  puts
end

puts 'Final Map'
puts '---------'
print_map(map)
puts

COMPONENT_TO_MILLIS = {
  Trace::TOP_BOTTOM => 2,
  Trace::LEFT_RIGHT => 3,
  Trace::BOTTOM_RIGHT => 5,
  Trace::LEFT_BOTTOM => 7,
  Trace::TOP_RIGHT => 11,
  Trace::TOP_LEFT => 13,
}
COMPONENT_TO_MILLIS.default = 0

def milliseconds_to_build(map)
  map.map.with_index do |row, x|
    row
      .map.with_index { |_, y| Trace.new(Coord.for(map, x, y)) }
      .map(&:milliseconds_to_build)
      .sum
  end
  .sum
end

answer = milliseconds_to_build(map)

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
