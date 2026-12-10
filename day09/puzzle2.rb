#!/usr/bin/env ruby

require './coord'
require './trace'

# Login to https://adventofcode.com/2026/day/9/input to download 'input.txt'.

# lines = readlines
# lines = File.readlines('sample1.txt', chomp: true)
# ANSWER = 662_985 # (in 80 ms)
# lines = File.readlines('sample2.txt', chomp: true)
# ANSWER = 50_104 # (in 74 ms)
# lines = File.readlines('sample3.txt', chomp: true)
# ANSWER = 2_663_193 # (in 3,182 ms)
lines = File.readlines('input.txt', chomp: true)
ANSWER = -1 # (in ? ms)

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

  puts 'Intermediary Map'
  puts '----------------'
  print_map(map)
  puts
end

puts 'Final Map'
puts '---------'
print_map(map)
puts

num_broken = map.map.with_index do |row, x|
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

num_rows = map.size
num_cols = map.first.size
num_cells = num_rows * num_cols
num_obstructions = map.sum { |row| row.reduce(0) { |acc, cell| acc += 1 if cell == Trace::OBSTRUCTION; acc } }

puts 'Stats'
puts '-----'
puts "Number rows: #{num_rows}"
puts "Number columns: #{num_cols}"
puts "Number cells: #{num_cells}"
puts "Number obstructions: #{num_obstructions}"
puts "Number of broken tiles: #{num_broken} (#{num_broken.size})"
puts "Number of permutations: #{num_broken.reduce(&:*) || 1}"
puts "Versus: #{6 ** num_broken.size}"
puts

def follow_segment(map, origin, segment_start, coord, segment = [])
  return nil unless coord

  # puts "#{'> ' * segment.size}follow_segment #{origin} | #{segment_start} -- #{coord} \"#{coord.tile}\" segment: #{segment.join(' ')}"

  segment_so_far = segment + [coord]

  return nil if coord == segment_start
  return nil if coord == segment[-2]
  return segment_so_far if !segment.empty? && (coord == origin)
  return nil if segment.include?(coord)

  case coord.tile
  when Trace::TOP_LEFT then follow_segment(map, origin, segment_start, coord.up, segment_so_far) || follow_segment(map, origin, segment_start, coord.left, segment_so_far)
  when Trace::TOP_BOTTOM then follow_segment(map, origin, segment_start, coord.up, segment_so_far) || follow_segment(map, origin, segment_start, coord.down, segment_so_far)
  when Trace::TOP_RIGHT then follow_segment(map, origin, segment_start, coord.up, segment_so_far) || follow_segment(map, origin, segment_start, coord.right, segment_so_far)
  when Trace::LEFT_BOTTOM then follow_segment(map, origin, segment_start, coord.left, segment_so_far) || follow_segment(map, origin, segment_start, coord.down, segment_so_far)
  when Trace::LEFT_RIGHT then follow_segment(map, origin, segment_start, coord.left, segment_so_far) || follow_segment(map, origin, segment_start, coord.right, segment_so_far)
  when Trace::BOTTOM_RIGHT then follow_segment(map, origin, segment_start, coord.down, segment_so_far) || follow_segment(map, origin, segment_start, coord.right, segment_so_far)
  when Trace::BROKEN then segment_so_far
  else
    raise "Problem at #{coord}"
  end
end

def find_circuit(map, coord, target_length, path = [])
  return false unless coord

  # puts "#{'  ' * path.size}find_circuit #{coord} \"#{coord.tile}\" path: #{path.join(' ')}"

  return false if coord == path[-2]
  return path.size == target_length if coord == path.first
  return false if path.include?(coord)

  trace = Trace.new(coord)
  path_so_far = path + [coord]

  if coord.tile == Trace::BROKEN
    if path.last == coord.up
      if trace.can_connect_to_left? && find_circuit(map, coord.left, target_length, path_so_far)
        coord.tile = Trace::TOP_LEFT
        return true
      elsif trace.can_connect_to_bottom? && find_circuit(map, coord.down, target_length, path_so_far)
        coord.tile = Trace::TOP_BOTTOM
        return true
      elsif trace.can_connect_to_right? && find_circuit(map, coord.right, target_length, path_so_far)
        coord.tile = Trace::TOP_RIGHT
        return true
      else
        return false
      end
    elsif path.last == coord.left
      if trace.can_connect_to_top? && find_circuit(map, coord.up, target_length, path_so_far)
        coord.tile = Trace::TOP_LEFT
        return true
      elsif trace.can_connect_to_bottom? && find_circuit(map, coord.down, target_length, path_so_far)
        coord.tile = Trace::LEFT_BOTTOM
        return true
      elsif trace.can_connect_to_right? && find_circuit(map, coord.right, target_length, path_so_far)
        coord.tile = Trace::LEFT_RIGHT
        return true
      else
        return false
      end
    elsif path.last == coord.down
      if trace.can_connect_to_top? && find_circuit(map, coord.up, target_length, path_so_far)
        coord.tile = Trace::TOP_BOTTOM
        return true
      elsif trace.can_connect_to_left? && find_circuit(map, coord.left, target_length, path_so_far)
        coord.tile = Trace::LEFT_BOTTOM
        return true
      elsif trace.can_connect_to_right? && find_circuit(map, coord.right, target_length, path_so_far)
        coord.tile = Trace::BOTTOM_RIGHT
        return true
      else
        return false
      end
    elsif path.last == coord.right
      if trace.can_connect_to_top? && find_circuit(map, coord.up, target_length, path_so_far)
        coord.tile = Trace::TOP_RIGHT
        return true
      elsif trace.can_connect_to_left? && find_circuit(map, coord.left, target_length, path_so_far)
        coord.tile = Trace::LEFT_RIGHT
        return true
      elsif trace.can_connect_to_bottom? && find_circuit(map, coord.down, target_length, path_so_far)
        coord.tile = Trace::BOTTOM_RIGHT
        return true
      else
        return false
      end
    else
      puts 'Broken Map'
      puts '----------'
      print_map map, path_so_far
      raise "Broken at #{coord}"
    end
  else
    segment = follow_segment(map, path_so_far.first, path.last, coord)
    jump_to = segment.pop
    # puts "#{'  ' * (path.size + segment.size)}#{'*' * segment.size}Jumping to #{jump_to}"
    # print_map map, path + segment
    find_circuit(map, jump_to, target_length, path + segment)
  end
end

puts 'Finding circuit'
puts '---------------'

find_circuit(map, Coord.for(map, 0, 0), num_cells - num_obstructions)

puts

puts 'Solved Circuit'
puts '--------------'
print_map(map)
puts

answer = map.map.with_index do |row, x|
  row
    .map.with_index { |_, y| Trace.new(Coord.for(map, x, y)) }
    .map(&:milliseconds_to_build)
    .sum
end
.sum

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
