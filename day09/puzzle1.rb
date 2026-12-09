#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/9/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample1.txt', chomp: true)
ANSWER = 290_521 # (in 62 ms)
# lines = File.readlines('sample2.txt', chomp: true)
# ANSWER = 50_104 # (in 58 ms)
# lines = File.readlines('sample3.txt', chomp: true)
# ANSWER = 1_853_455 # (in 62 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 8_071_106_047 # (in 295 ms)

TOP_LEFT = '┘'
TOP_BOTTOM = '│'
TOP_RIGHT = '└'

LEFT_RIGHT = '─'
LEFT_BOTTOM = '┐'

BOTTOM_RIGHT = '┌'

BROKEN = ' '
OBSTRUCTION = '▒'

CHARACTER_MAP = {
  '|' => TOP_BOTTOM,
  '-' => LEFT_RIGHT,
  'F' => BOTTOM_RIGHT,
  '7' => LEFT_BOTTOM,
  'L' => TOP_RIGHT,
  'J' => TOP_LEFT,
  '#' => OBSTRUCTION,
  '.' => BROKEN,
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

TOP_CONNECTORS = [LEFT_BOTTOM, TOP_BOTTOM, BOTTOM_RIGHT]
LEFT_CONNECTORS = [BOTTOM_RIGHT, LEFT_RIGHT, TOP_RIGHT]
BOTTOM_CONNECTORS = [TOP_LEFT, TOP_BOTTOM, TOP_RIGHT]
RIGHT_CONNECTORS = [TOP_LEFT, LEFT_RIGHT, LEFT_BOTTOM]

def connects_to_top?(map, x, y) = (y-1) >= 0 && TOP_CONNECTORS.include?(map[y-1][x])
def connects_to_left?(map, x, y) = (x-1) >= 0 && LEFT_CONNECTORS.include?(map[y][x-1])
def connects_to_bottom?(map, x, y) = (y+1) < map.size && BOTTOM_CONNECTORS.include?(map[y+1][x])
def connects_to_right?(map, x, y) = (x+1) < map[x].size && RIGHT_CONNECTORS.include?(map[y][x+1])

def can_connect_to_top?(map, x, y) = (y-1) >= 0 && ([BROKEN] + TOP_CONNECTORS).include?(map[y-1][x])
def can_connect_to_left?(map, x, y) = (x-1) >= 0 && ([BROKEN] + LEFT_CONNECTORS).include?(map[y][x-1])
def can_connect_to_bottom?(map, x, y) = (y+1) < map.size && ([BROKEN] + BOTTOM_CONNECTORS).include?(map[y+1][x])
def can_connect_to_right?(map, x, y) = (x+1) < map[x].size && ([BROKEN] + RIGHT_CONNECTORS).include?(map[y][x+1])

COMPONENT_TO_MILLIS = {
  TOP_BOTTOM => 2,
  LEFT_RIGHT => 3,
  BOTTOM_RIGHT => 5,
  LEFT_BOTTOM => 7,
  TOP_RIGHT => 11,
  TOP_LEFT => 13,
}
COMPONENT_TO_MILLIS.default = 0

def milliseconds_to_build(map)
  map.map.with_index do |row, y|
    row.map.with_index do |cell, x|
      COMPONENT_TO_MILLIS[cell] * (1 + (x * 1_000) + y)
    end
  end
  .flatten
  .sum
end

has_changed = true

while has_changed
  has_changed = false

  map.each.with_index do |row, y|
    row.each.with_index do |cell, x|
      next unless cell == BROKEN

      connects = [
        connects_to_top?(map, x, y),
        connects_to_left?(map, x, y),
        connects_to_bottom?(map, x, y),
        connects_to_right?(map, x, y),
      ]

      if connects.select { it }.size == 2
        if connects_to_top?(map, x, y)
          map[y][x] = TOP_RIGHT if connects_to_right?(map, x, y)
          map[y][x] = TOP_BOTTOM if connects_to_bottom?(map, x, y)
          map[y][x] = TOP_LEFT if connects_to_left?(map, x, y)
        elsif connects_to_left?(map, x, y)
          map[y][x] = TOP_LEFT if connects_to_top?(map, x, y)
          map[y][x] = LEFT_RIGHT if connects_to_right?(map, x, y)
          map[y][x] = LEFT_BOTTOM if connects_to_bottom?(map, x, y)
        elsif connects_to_bottom?(map, x, y)
          map[y][x] = BOTTOM_RIGHT if connects_to_right?(map, x, y)
          map[y][x] = TOP_BOTTOM if connects_to_top?(map, x, y)
          map[y][x] = LEFT_BOTTOM if connects_to_left?(map, x, y)
        elsif connects_to_right?(map, x, y)
          map[y][x] = TOP_RIGHT if connects_to_top?(map, x, y)
          map[y][x] = LEFT_RIGHT if connects_to_left?(map, x, y)
          map[y][x] = BOTTOM_RIGHT if connects_to_bottom?(map, x, y)
        end
      end

      can_connect = [
        can_connect_to_top?(map, x, y),
        can_connect_to_left?(map, x, y),
        can_connect_to_bottom?(map, x, y),
        can_connect_to_right?(map, x, y),
      ]

      if map[y][x] == BROKEN && can_connect.select { it }.size == 2
        if can_connect_to_top?(map, x, y)
          map[y][x] = TOP_RIGHT if can_connect_to_right?(map, x, y)
          map[y][x] = TOP_BOTTOM if can_connect_to_bottom?(map, x, y)
          map[y][x] = TOP_LEFT if can_connect_to_left?(map, x, y)
        elsif can_connect_to_left?(map, x, y)
          map[y][x] = TOP_LEFT if can_connect_to_top?(map, x, y)
          map[y][x] = LEFT_RIGHT if can_connect_to_right?(map, x, y)
          map[y][x] = LEFT_BOTTOM if can_connect_to_bottom?(map, x, y)
        elsif can_connect_to_bottom?(map, x, y)
          map[y][x] = BOTTOM_RIGHT if can_connect_to_right?(map, x, y)
          map[y][x] = TOP_BOTTOM if can_connect_to_top?(map, x, y)
          map[y][x] = LEFT_BOTTOM if can_connect_to_left?(map, x, y)
        elsif can_connect_to_right?(map, x, y)
          map[y][x] = TOP_RIGHT if can_connect_to_top?(map, x, y)
          map[y][x] = LEFT_RIGHT if can_connect_to_left?(map, x, y)
          map[y][x] = BOTTOM_RIGHT if can_connect_to_bottom?(map, x, y)
        end
      end

      old_cell = cell
      new_cell = map[y][x]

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

answer = milliseconds_to_build(map)

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
