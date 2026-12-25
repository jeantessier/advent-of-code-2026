#!/usr/bin/env ruby

require './coord'

lines = File.readlines('sample.txt', chomp: true)
# lines = File.readlines('input.txt', chomp: true)

def print_plantuml(region, map, out = $stdout)
  out.puts '@startuml'
  out.puts
  out.puts 'skin rose'
  out.puts 'skinparam style strictuml'
  out.puts 'skinparam backgroundColor transparent'
  out.puts
  out.puts "[*] --> region#{region}"
  out.puts
  out.puts "state region#{region} as \"Region #{region}\" #transparent {"

  map.collect.with_index do |row, x|
    row.collect.with_index do |cell, y|
      next if cell == '#'

      Coord.new(map, x, y)
    end
  end
  .flatten
  .compact
  .each do |coord|
    state = "coord_#{coord.x}_#{coord.y}"
    out.puts "    [*] --> #{state}" if coord.position == '@'
    out.puts "    state #{state} as \"#{coord.x}, #{coord.y}\""
    out.puts "    #{state} --> [*]" if coord.position == 'S'
    {
      U: coord.up,
      D: coord.down,
      L: coord.left,
      R: coord.right,
    }.each do |direction, other|
      other_state = other.position == '#' ? state : "coord_#{other.x}_#{other.y}"
      out.puts "    #{state} --> #{other_state} : #{direction}"
    end
  end

  out.puts '}'
  out.puts
  out.puts '@enduml'
end

# Main

groups_of_lines = [[]]
lines.each do |line|
  if line.empty?
    groups_of_lines << []
  else
    groups_of_lines.last << line
  end
end

groups_of_lines.each_with_index do |group, i|
  File.open("region_#{i + 1}.puml", 'w') do |out|
    print_plantuml(i + 1, group.map(&:chars), out)
  end
end
