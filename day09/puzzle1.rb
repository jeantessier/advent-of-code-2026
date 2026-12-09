#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/9/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample1_1.txt', chomp: true)
ANSWER = 290_521 # (in 52 ms)
# lines = File.readlines('sample1_2.txt', chomp: true)
# ANSWER = 50_104 # (in 53 ms)
# lines = File.readlines('sample1_3.txt', chomp: true)
# ANSWER = 1_853_455 # (in 52 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 8_071_106_047 # (in 298 ms)

# Renders the map (on *STDOUT* by default)
def print_map(map, out = $stdout)
  map.each do |row|
    out.puts row.join
  end
end

map = lines.map(&:chars)

puts 'Map'
puts '---'
print_map(map)
puts

COMPONENTS = {
  '|' => 2,
  '-' => 3,
  'F' => 5,
  '7' => 7,
  'L' => 11,
  'J' => 13,
}
COMPONENTS.default = 0

TOP_CONNECTORS = ['7', '|', 'F']
LEFT_CONNECTORS = ['F', '-', 'L']
BOTTOM_CONNECTORS = ['J', '|', 'L']
RIGHT_CONNECTORS = ['J', '-', '7']

def connects_to_top?(map, x, y) = (y-1) >= 0 && TOP_CONNECTORS.include?(map[y-1][x])
def connects_to_left?(map, x, y) = (x-1) >= 0 && LEFT_CONNECTORS.include?(map[y][x-1])
def connects_to_bottom?(map, x, y) = (y+1) < map.size && BOTTOM_CONNECTORS.include?(map[y+1][x])
def connects_to_right?(map, x, y) = (x+1) < map[x].size && RIGHT_CONNECTORS.include?(map[y][x+1])

def can_connect_to_top?(map, x, y) = (y-1) >= 0 && (['.'] + TOP_CONNECTORS).include?(map[y-1][x])
def can_connect_to_left?(map, x, y) = (x-1) >= 0 && (['.'] + LEFT_CONNECTORS).include?(map[y][x-1])
def can_connect_to_bottom?(map, x, y) = (y+1) < map.size && (['.'] + BOTTOM_CONNECTORS).include?(map[y+1][x])
def can_connect_to_right?(map, x, y) = (x+1) < map[x].size && (['.'] + RIGHT_CONNECTORS).include?(map[y][x+1])

def milliseconds_to_build(map)
  map.map.with_index do |row, y|
    row.map.with_index do |cell, x|
      COMPONENTS[cell] * (1 + (x * 1_000) + y)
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
      next unless cell == '.'

      connects = [
        connects_to_top?(map, x, y),
        connects_to_left?(map, x, y),
        connects_to_bottom?(map, x, y),
        connects_to_right?(map, x, y),
      ]

      if connects.select { it }.size == 2
        if connects_to_top?(map, x, y)
          map[y][x] = 'L' if connects_to_right?(map, x, y)
          map[y][x] = '|' if connects_to_bottom?(map, x, y)
          map[y][x] = 'J' if connects_to_left?(map, x, y)
        elsif connects_to_left?(map, x, y)
          map[y][x] = 'J' if connects_to_top?(map, x, y)
          map[y][x] = '-' if connects_to_right?(map, x, y)
          map[y][x] = '7' if connects_to_bottom?(map, x, y)
        elsif connects_to_bottom?(map, x, y)
          map[y][x] = 'F' if connects_to_right?(map, x, y)
          map[y][x] = '|' if connects_to_top?(map, x, y)
          map[y][x] = '7' if connects_to_left?(map, x, y)
        elsif connects_to_right?(map, x, y)
          map[y][x] = 'L' if connects_to_top?(map, x, y)
          map[y][x] = '-' if connects_to_left?(map, x, y)
          map[y][x] = 'F' if connects_to_bottom?(map, x, y)
        end
      end

      old_cell = cell
      new_cell = map[y][x]

      can_connect = [
        can_connect_to_top?(map, x, y),
        can_connect_to_left?(map, x, y),
        can_connect_to_bottom?(map, x, y),
        can_connect_to_right?(map, x, y),
      ]

      if old_cell == new_cell && can_connect.select { it }.size == 2
        if can_connect_to_top?(map, x, y)
          map[y][x] = 'L' if can_connect_to_right?(map, x, y)
          map[y][x] = '|' if can_connect_to_bottom?(map, x, y)
          map[y][x] = 'J' if can_connect_to_left?(map, x, y)
        elsif can_connect_to_left?(map, x, y)
          map[y][x] = 'J' if can_connect_to_top?(map, x, y)
          map[y][x] = '-' if can_connect_to_right?(map, x, y)
          map[y][x] = '7' if can_connect_to_bottom?(map, x, y)
        elsif can_connect_to_bottom?(map, x, y)
          map[y][x] = 'F' if can_connect_to_right?(map, x, y)
          map[y][x] = '|' if can_connect_to_top?(map, x, y)
          map[y][x] = '7' if can_connect_to_left?(map, x, y)
        elsif can_connect_to_right?(map, x, y)
          map[y][x] = 'L' if can_connect_to_top?(map, x, y)
          map[y][x] = '-' if can_connect_to_left?(map, x, y)
          map[y][x] = 'F' if can_connect_to_bottom?(map, x, y)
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
