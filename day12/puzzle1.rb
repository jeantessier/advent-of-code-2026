#!/usr/bin/env ruby

require './mundane_room'
require './recursive_room'

# Login to https://adventofcode.com/2026/day/12/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 19472200 # (in ? ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = -1 # (in ? ms)

rooms = {}
current_room = nil
current_map = []

lines.each do |line|
  if line.start_with?('Room')
    name = line[6]
    current_room = { name: }
    rooms[name] = current_room
  elsif line.empty?
    unless current_map.empty?
      if current_map.first.first == '#'
        current_room[:mundane] = MundaneRoom.new(current_room[:name], current_map)
      else
        current_room[:recursive] = RecursiveRoom.new(current_room[:name], current_map)
      end
    end

    current_map = []
  else
    current_map << line.chars
  end
end

unless current_map.empty?
  if current_map.first.first == '#'
    current_room[:mundane] = MundaneRoom.new(current_room[:name], current_map)
  else
    current_room[:recursive] = RecursiveRoom.new(current_room[:name], current_map)
  end
end

puts "Rooms (#{rooms.size})"
puts '-----'
rooms.each do |name, room|
  puts
  puts "Room \"#{name}\""
  room[:recursive].map.zip(room[:mundane].map).each do |(recursive_row, mundane_row)|
    puts "          #{recursive_row.join}          #{mundane_row.join}"
  end
  puts
  'ULDR'
    .chars
    .map(&:to_sym)
    .combination(2)
    .each do |from, to|
    puts "          #{from} -> #{to}: #{room[:recursive].side_to_side_distances[from][to]}          #{from} -> #{to}: #{room[:mundane].side_to_side_distances[from][to]}"
  end
end
puts

answer = lines.size

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
