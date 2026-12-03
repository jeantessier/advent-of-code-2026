#!/usr/bin/env ruby

require './coord'

# Login to https://adventofcode.com/2026/day/3/input to download 'input.txt'.

# lines = readlines
# lines = File.readlines('sample1_1.txt', chomp: true)
# ANSWER = 1 # (in 53 ms)
# lines = File.readlines('sample1_2.txt', chomp: true)
# ANSWER = 1 # (in ? ms)
# lines = File.readlines('sample1_3.txt', chomp: true)
# ANSWER = 1 # (in ? ms)
# lines = File.readlines('sample1_4.txt', chomp: true)
# ANSWER = 1 # (in ? ms)
# lines = File.readlines('sample1_5.txt', chomp: true)
# ANSWER = 2 # (in ? ms)
# lines = File.readlines('sample1_6.txt', chomp: true)
# ANSWER = 2 # (in ? ms)
# lines = File.readlines('sample1_7.txt', chomp: true)
# ANSWER = 2 # (in ? ms)
# lines = File.readlines('sample1_8.txt', chomp: true)
# ANSWER = 2 # (in ? ms)
# lines = File.readlines('sample1_9.txt', chomp: true)
# ANSWER = 5 # (in ? ms)
# lines = File.readlines('sample1_10.txt', chomp: true)
# ANSWER = 30 # (in ? ms)
lines = File.readlines('input.txt', chomp: true)
ANSWER = 327 # (in 70 ms)

# Renders the map (on *STDOUT* by default)
def print_map(map, out = $stdout)
  map.each do |row|
    out.puts row.join
  end
end

map = lines.map do |line|
  line.chars
end

puts 'Map'
puts '---'
print_map(map)
puts

x_range = 0...map.size
y_range = 0...map.first.size

puts 'Ranges'
puts '------'
puts "x_range: #{x_range}"
puts "y_range: #{y_range}"
puts

coords = x_range.collect do |x|
    y_range.collect do |y|
      map[x][y] == '#' ? Coord.new(map:, x:, y:) : nil
    end
  end
  .flatten
  .compact

puts "Coords (#{coords.length})"
puts '------'
puts coords
puts

def square?(map, coord, delta_x, delta_y)
  map[coord.x][coord.y] == '#' &&
    map[coord.x + delta_x][coord.y] == '#' &&
    map[coord.x][coord.y + delta_y] == '#' &&
    map[coord.x + delta_x][coord.y + delta_y] == '#'
end

squares = coords.reduce([]) do |acc, coord|
  max_x = x_range.max - coord.x
  max_y = y_range.max - coord.y
  max_size = [max_x, max_y].min

  acc.concat(
    (1..max_size)
      .select { |size| square?(map, coord, size, size) }
      .collect { |size| [ coord, size ] }
  )
end

puts "Squares #{squares.length}"
puts '-------'
squares.each { |square| puts "#{square[0]} size: #{square[1]}" }
puts

total = squares.length

puts "Total: #{total}"
puts "OK" if total == ANSWER
