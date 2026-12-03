#!/usr/bin/env ruby

require './coord'

# Login to https://adventofcode.com/2026/day/3/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample2_1.txt', chomp: true)
ANSWER = 1 # (in 56 ms)
# lines = File.readlines('sample2_2.txt', chomp: true)
# ANSWER = 1 # (in 40 ms)
# lines = File.readlines('sample2_3.txt', chomp: true)
# ANSWER = 1 # (in 51 ms)
# lines = File.readlines('sample2_4.txt', chomp: true)
# ANSWER = 1 # (in 54 ms)
# lines = File.readlines('sample2_5.txt', chomp: true)
# ANSWER = 6 # (in 54 ms)
# lines = File.readlines('sample2_6.txt', chomp: true)
# ANSWER = 6 # (in 54 ms)
# lines = File.readlines('sample2_7.txt', chomp: true)
# ANSWER = 5 # (in 54 ms)
# lines = File.readlines('sample2_8.txt', chomp: true)
# ANSWER = 196 # (in 67 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 1242 # (in 16,797 ms)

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

puts "Coords #{coords.length}"
puts '------'
puts coords
puts

def square?(map, coord, delta_x, delta_y)
  p1 = Coord.new(coord.map, coord.x, coord.y)
  p2 = Coord.new(p1.map, p1.x + delta_x, p1.y + delta_y)
  p3 = Coord.new(p2.map, p2.x - delta_y, p2.y + delta_x)
  p4 = Coord.new(p3.map, p3.x - delta_x, p3.y - delta_y)

  return unless [p1, p2, p3, p4].all?(&:valid?)

  map[p1.x][p1.y] == '#' &&
    map[p2.x][p2.y] == '#' &&
    map[p3.x][p3.y] == '#' &&
    map[p4.x][p4.y] == '#'
end

squares = coords.reduce([]) do |acc, coord|
  puts "*** Exploring #{coord}"

  max_x = x_range.max - coord.x
  max_y = y_range.max - coord.y
  max_size = Math.sqrt(max_x**2 + max_y**2)

  acc.concat(
    (1..max_size).collect do |size|
      (1..size)
        .select { |delta_x| square?(map, coord, delta_x, size - delta_x) }
        .collect { |delta_x| [coord, delta_x, size - delta_x] }
    end
    .flatten(1)
  )
end

puts

puts "Squares #{squares.length}"
puts '-------'
squares.each { |square| puts "#{square[0]} delta_x: #{square[1]} delta_y: #{square[2]}" }
puts

total = squares.length

puts "Total: #{total}"
puts 'OK' if total == ANSWER
