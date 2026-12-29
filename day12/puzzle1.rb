#!/usr/bin/env ruby

require './mundane_room'
require './recursive_room'

# Login to https://adventofcode.com/2026/day/12/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample.txt', chomp: true)
ANSWER = 19472200 # (in ? ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = -1 # (in ? ms)

ROOM_REGEX = /Room "(?<room>.)":/
MUNDANE_REGEX = /^[#.]+$/

rooms = {}
current_room = nil
recursive_map = []
mundane_map = []

lines.each do |line|
  room_match = line.match(ROOM_REGEX)
  mundane_match = line.match(MUNDANE_REGEX)

  if room_match
    current_room = {
      name: room_match[:room],
    }
    rooms[room_match[:room]] = current_room
  elsif mundane_match
    mundane_map << line
  elsif line.empty?
    current_room[:mundane] = MundaneRoom.new(current_room[:name], mundane_map) unless mundane_map.empty?
    current_room[:recursive] = RecursiveRoom.new(current_room[:name], recursive_map) unless recursive_map.empty?

    mundane_map = []
    recursive_map = []
  else
    recursive_map << line
  end
end

puts "Rooms (#{rooms.size})"
puts '-----'
rooms.each do |name, room|
  puts
  puts "Room \"#{name}\""
  room[:recursive].zip(room[:mundane]).each do |(recursive_row, mundane_row)|
    puts "          #{recursive_row.join}          #{mundane_row.join}"
  end
end
puts

answer = lines.size

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
