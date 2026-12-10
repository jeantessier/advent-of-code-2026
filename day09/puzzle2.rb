#!/usr/bin/env ruby

require './coord'
require './trace'

# Login to https://adventofcode.com/2026/day/9/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample1.txt', chomp: true)
ANSWER = 662_985 # (in 55 ms)
# lines = File.readlines('sample2.txt', chomp: true)
# ANSWER = 50_104 # (in 53 ms)
# lines = File.readlines('sample3.txt', chomp: true)
# ANSWER = 2_663_193 # (in 65 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 8727748322 # (in 2,561 ms)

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
def print_map(map, path = [], out = $stdout)
  map.each.with_index do |row, x|
    out.puts row.map.with_index { |cell, y| path.include?(Coord.for(map, x, y)) ? 'X' : cell }.join
  end
end

map = lines.map do |row|
  row.chars.map do |cell|
    CHARACTER_MAP[cell]
  end
end

puts 'Starting Map'
puts '------------'
print_map(map)
puts

has_changed = true

while has_changed
  has_changed = false

  map.each.with_index do |row, x|
    row.each.with_index do |cell, y|
      next unless cell == Trace::BROKEN

      coord = Coord.for(map, x, y)
      trace = Trace.new(coord)

      if trace.connection_number == 2
        if trace.connected_to_top?
          coord.tile = Trace::TOP_RIGHT if trace.connected_to_right?
          coord.tile = Trace::TOP_BOTTOM if trace.connected_to_bottom?
          coord.tile = Trace::TOP_LEFT if trace.connected_to_left?
        elsif trace.connected_to_left?
          coord.tile = Trace::TOP_LEFT if trace.connected_to_top?
          coord.tile = Trace::LEFT_RIGHT if trace.connected_to_right?
          coord.tile = Trace::LEFT_BOTTOM if trace.connected_to_bottom?
        elsif trace.connected_to_bottom?
          coord.tile = Trace::BOTTOM_RIGHT if trace.connected_to_right?
          coord.tile = Trace::TOP_BOTTOM if trace.connected_to_top?
          coord.tile = Trace::LEFT_BOTTOM if trace.connected_to_left?
        elsif trace.connected_to_right?
          coord.tile = Trace::TOP_RIGHT if trace.connected_to_top?
          coord.tile = Trace::LEFT_RIGHT if trace.connected_to_left?
          coord.tile = Trace::BOTTOM_RIGHT if trace.connected_to_bottom?
        end
      end

      if coord.tile == Trace::BROKEN && trace.connection_potential == 2
        if trace.can_connect_to_top?
          coord.tile = Trace::TOP_RIGHT if trace.can_connect_to_right?
          coord.tile = Trace::TOP_BOTTOM if trace.can_connect_to_bottom?
          coord.tile = Trace::TOP_LEFT if trace.can_connect_to_left?
        elsif trace.can_connect_to_left?
          coord.tile = Trace::TOP_LEFT if trace.can_connect_to_top?
          coord.tile = Trace::LEFT_RIGHT if trace.can_connect_to_right?
          coord.tile = Trace::LEFT_BOTTOM if trace.can_connect_to_bottom?
        elsif trace.can_connect_to_bottom?
          coord.tile = Trace::BOTTOM_RIGHT if trace.can_connect_to_right?
          coord.tile = Trace::TOP_BOTTOM if trace.can_connect_to_top?
          coord.tile = Trace::LEFT_BOTTOM if trace.can_connect_to_left?
        elsif trace.can_connect_to_right?
          coord.tile = Trace::TOP_RIGHT if trace.can_connect_to_top?
          coord.tile = Trace::LEFT_RIGHT if trace.can_connect_to_left?
          coord.tile = Trace::BOTTOM_RIGHT if trace.can_connect_to_bottom?
        end
      end

      old_cell = cell
      new_cell = coord.tile

      has_changed ||= old_cell != new_cell
    end
  end
end

puts 'Intermediary Map'
puts '----------------'
print_map(map)
puts

def collect_broken_options(map)
  map.map.with_index do |row, x|
    row.map.with_index do |cell, y|
      if cell == Trace::BROKEN
        trace = Trace.new(Coord.for(map, x, y))

        case trace.connection_number
        when 0
          case trace.freedom_potential
          when 2 then 1
          when 3 then 3
          when 4 then 6
          else raise "Problem at #{coord}: connection_number is #{trace.connection_number} and freedom_potential is #{trace.freedom_potential}"
          end
        when 1 then trace.freedom_potential
        when 2 then 1
        else raise "Problem at #{coord}: connection_number is #{trace.connection_number}"
        end
      end
    end
  end
  .flatten
  .compact
end

def collect_stats(map, broken_options)
  {
    rows: map.size,
    cols: map.first.size,
    cells: map.size * map.first.size,
    obstructions: map.sum { |row| row.select { |cell| cell == Trace::OBSTRUCTION }.size },
    broken_options: broken_options,
    permutations: broken_options.reduce(&:*) || 1,
    max_permutations: 6 ** broken_options.size,
  }
end

def print_stats(stats, segments)
  puts 'Stats'
  puts '-----'
  puts "Number rows: #{stats[:rows]}"
  puts "Number columns: #{stats[:cols]}"
  puts "Number cells: #{stats[:cells]}"
  puts "Number obstructions: #{stats[:obstructions]}"
  puts "Number of broken tiles: #{stats[:broken_options]} (#{stats[:broken_options].size})"
  puts "Number of permutations: #{stats[:permutations]}"
  puts "Maximum permutations: #{stats[:max_permutations]}"
  puts "Number of segments: #{segments.size}"
  puts
end

def find_segment_remote_end(from_trace, to_trace)
  until to_trace.broken?
    next_trace = to_trace.connectable_neighbors.find { |other| other != from_trace }
    from_trace = to_trace
    to_trace = next_trace
  end

  to_trace
end

def find_segments(map)
  map
    .map.with_index { |row, x| row.map.with_index { |_, y| Coord.for(map, x, y) } }
    .flatten
    .map { |coord| Trace.new coord }
    .select(&:broken?)
    .select { |trace| trace.connection_number == 1 }
    .reduce([]) do |acc, trace|
    if trace.connected_to_top?
      acc << [trace, find_segment_remote_end(trace, trace.up)]
    elsif trace.connected_to_left?
      acc << [trace, find_segment_remote_end(trace, trace.left)]
    elsif trace.connected_to_bottom?
      acc << [trace, find_segment_remote_end(trace, trace.down)]
    elsif trace.connected_to_right?
      acc << [trace, find_segment_remote_end(trace, trace.right)]
    end

    acc
  end
end

# Looks for tiles at the end of a segment with two potential neighbors,
# where one of these neighbors is the other end of the segment.
# It sets the tile to connect the segment to the potential neighbor that is
# **not** the segment's other end.
#
# @return boolean whether any tiles were changed
def simplify_for_segments(map, segments)
  has_changed = false

  map
    .map.with_index { |row, x| row.map.with_index { |_, y| Coord.for(map, x, y) } }
    .flatten
    .map { |coord| Trace.new coord }
    .select(&:broken?)
    .select { |trace| trace.connection_number == 1 }
    .select { |trace| trace.freedom_potential == 2 }
    .select { |trace| trace.free_neighbors.reject { |other| segments.include?([trace, other]) }.size == 1 }
    .each do |trace|
      old_cell = trace.tile

      remote_end = segments.find { |segment| segment.first == trace }.last
      if trace.connected_to_top?
        trace.tile = Trace::TOP_LEFT if trace.free_to_left? && trace.left != remote_end
        trace.tile = Trace::TOP_BOTTOM if trace.free_to_bottom? && trace.down != remote_end
        trace.tile = Trace::TOP_RIGHT if trace.free_to_right? && trace.right != remote_end
      elsif trace.connected_to_left?
        trace.tile = Trace::TOP_LEFT if trace.free_to_top? && trace.up != remote_end
        trace.tile = Trace::LEFT_BOTTOM if trace.free_to_bottom? && trace.down != remote_end
        trace.tile = Trace::LEFT_RIGHT if trace.free_to_right? && trace.right != remote_end
      elsif trace.connected_to_bottom?
        trace.tile = Trace::TOP_BOTTOM if trace.free_to_top? && trace.up != remote_end
        trace.tile = Trace::LEFT_BOTTOM if trace.free_to_left? && trace.left != remote_end
        trace.tile = Trace::BOTTOM_RIGHT if trace.free_to_right? && trace.right != remote_end
      elsif trace.connected_to_right?
        trace.tile = Trace::TOP_RIGHT if trace.free_to_top? && trace.up != remote_end
        trace.tile = Trace::LEFT_RIGHT if trace.free_to_left? && trace.left != remote_end
        trace.tile = Trace::BOTTOM_RIGHT if trace.free_to_bottom? && trace.down != remote_end
      else
        raise "Problem at #{coord}"
      end

      new_cell = trace.tile

      has_changed ||= old_cell != new_cell
    end

  has_changed
end

# Looks for tiles with two connections.
# It sets the tile to connect these two neighbors.
#
# @return boolean whether any tiles were changed
def simplify_for_connections(map)
  has_changed = false

  map
    .map.with_index { |row, x| row.map.with_index { |_, y| Coord.for(map, x, y) } }
    .flatten
    .map { |coord| Trace.new coord }
    .select(&:broken?)
    .select { |trace| trace.connection_number == 2 }
    .each do |trace|
      old_cell = trace.tile

      trace.tile = Trace::TOP_LEFT if trace.connected_to_top? && trace.connected_to_left?
      trace.tile = Trace::TOP_BOTTOM if trace.connected_to_top? && trace.connected_to_bottom?
      trace.tile = Trace::TOP_RIGHT if trace.connected_to_top? && trace.connected_to_right?
      trace.tile = Trace::LEFT_BOTTOM if trace.connected_to_left? && trace.connected_to_bottom?
      trace.tile = Trace::LEFT_RIGHT if trace.connected_to_left? && trace.connected_to_right?
      trace.tile = Trace::BOTTOM_RIGHT if trace.connected_to_bottom? && trace.connected_to_right?

      new_cell = trace.tile

      has_changed ||= old_cell != new_cell
    end

  has_changed
end

# Looks for tiles with one connection and only one potential neighbor.
# It sets the tile to connect these two neighbors.
#
# @return boolean whether any tiles were changed
def simplify_for_no_options(map)
  has_changed = false

  map
    .map.with_index { |row, x| row.map.with_index { |_, y| Coord.for(map, x, y) } }
    .flatten
    .map { |coord| Trace.new coord }
    .select(&:broken?)
    .select { |trace| trace.connection_number == 1 }
    .select { |trace| trace.freedom_potential == 1 }
    .each do |trace|
      old_cell = trace.tile

      if trace.connected_to_top?
        trace.tile = Trace::TOP_LEFT if trace.free_to_left?
        trace.tile = Trace::TOP_BOTTOM if trace.free_to_bottom?
        trace.tile = Trace::TOP_RIGHT if trace.free_to_right?
      elsif trace.connected_to_left?
        trace.tile = Trace::TOP_LEFT if trace.free_to_top?
        trace.tile = Trace::LEFT_BOTTOM if trace.free_to_bottom?
        trace.tile = Trace::LEFT_RIGHT if trace.free_to_right?
      elsif trace.connected_to_bottom?
        trace.tile = Trace::TOP_BOTTOM if trace.free_to_top?
        trace.tile = Trace::LEFT_BOTTOM if trace.free_to_left?
        trace.tile = Trace::BOTTOM_RIGHT if trace.free_to_right?
      elsif trace.connected_to_right?
        trace.tile = Trace::TOP_RIGHT if trace.free_to_top?
        trace.tile = Trace::LEFT_RIGHT if trace.free_to_left?
        trace.tile = Trace::BOTTOM_RIGHT if trace.free_to_bottom?
      else
        raise "Problem at #{coord}"
      end

      new_cell = trace.tile

      has_changed ||= old_cell != new_cell
    end

  has_changed
end

# Looks for tiles with no connections and only two potential neighbors.
# It sets the tile to connect these two neighbors.
#
# @return boolean whether any tiles were changed
def simplify_for_limited_options(map)
  has_changed = false

  map
    .map.with_index { |row, x| row.map.with_index { |_, y| Coord.for(map, x, y) } }
    .flatten
    .map { |coord| Trace.new coord }
    .select(&:broken?)
    .select { |trace| trace.connection_number == 0 }
    .select { |trace| trace.freedom_potential == 2 }
    .each do |trace|
    old_cell = trace.tile

    if trace.free_to_top?
      trace.tile = Trace::TOP_LEFT if trace.free_to_left?
      trace.tile = Trace::TOP_BOTTOM if trace.free_to_bottom?
      trace.tile = Trace::TOP_RIGHT if trace.free_to_right?
    elsif trace.free_to_left?
      trace.tile = Trace::TOP_LEFT if trace.free_to_top?
      trace.tile = Trace::LEFT_BOTTOM if trace.free_to_bottom?
      trace.tile = Trace::LEFT_RIGHT if trace.free_to_right?
    elsif trace.free_to_bottom?
      trace.tile = Trace::TOP_BOTTOM if trace.free_to_top?
      trace.tile = Trace::LEFT_BOTTOM if trace.free_to_left?
      trace.tile = Trace::BOTTOM_RIGHT if trace.free_to_right?
    elsif trace.free_to_right?
      trace.tile = Trace::TOP_RIGHT if trace.free_to_top?
      trace.tile = Trace::LEFT_RIGHT if trace.free_to_left?
      trace.tile = Trace::BOTTOM_RIGHT if trace.free_to_bottom?
    else
      raise "Problem at #{coord}"
    end

    new_cell = trace.tile

    has_changed ||= old_cell != new_cell
  end

  has_changed
end

has_changed = true

while has_changed
  stats = collect_stats(map, collect_broken_options(map))
  segments = find_segments(map)
  print_stats stats, segments

  changed_by_segments = simplify_for_segments(map, segments)
  changed_by_connections = simplify_for_connections(map)
  changed_by_no_options = simplify_for_no_options(map)
  changed_by_limited_options = simplify_for_limited_options(map)

  has_changed = changed_by_segments || changed_by_connections || changed_by_no_options || changed_by_limited_options

  puts "Simplified Map (#{has_changed ? 'has' : 'has not'} changed)"
  puts '--------------'
  print_map(map)
  puts
end

answer = map.map.with_index do |row, x|
  row
    .map.with_index { |_, y| Trace.new(Coord.for(map, x, y)) }
    .map(&:milliseconds_to_build)
    .sum
end
.sum

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
