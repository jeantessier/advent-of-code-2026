require 'bigdecimal'

require './coord'

class MundaneRoom
  attr_reader :name

  def initialize(name, lines)
    @name = name
    @map = lines.map(&:chars)
    @door_to_door = Hash.new { |h, k| h[k] = Hash.new(BigDecimal::INFINITY) }

    populate_distances
  end

  def init_distances
    @map.collect do |row|
      row.collect do |cell|
        cell == '.' ? nil : cell
      end
    end
  end

  def fill_out_distance_from(coord, distance = 1)
    coord.position = distance
    coord
      .neighbors
      .select { |neighbor| neighbor.position.nil? }
      .each do |neighbor|
        fill_out_distance_from(neighbor, distance + 1)
      end
  end

  def populate_distances
    distances_from_up = init_distances
    fill_out_distance_from(up_door(distances_from_up))
    @door_to_door[:U][:L] = @door_to_door[:L][:U] = left_door(distances_from_up).position
    @door_to_door[:U][:D] = @door_to_door[:D][:U] = down_door(distances_from_up).position
    @door_to_door[:U][:R] = @door_to_door[:R][:U] = right_door(distances_from_up).position

    distances_from_left = init_distances
    fill_out_distance_from(left_door(distances_from_left))
    @door_to_door[:L][:D] = @door_to_door[:D][:L] = down_door(distances_from_left).position
    @door_to_door[:L][:R] = @door_to_door[:R][:L] = right_door(distances_from_left).position

    distances_from_down = init_distances
    fill_out_distance_from(down_door(distances_from_down))
    @door_to_door[:D][:R] = @door_to_door[:R][:D] = right_door(distances_from_down).position
  end

  def x_range
    @x_range ||= 0...@map.size
  end

  def y_range
    @y_range ||= 0...@map.first.size
  end

  def up_door(relative_map = nil) = Coord.new(relative_map || @map, x_range.min, @map.first.find_index('.'))
  def down_door(relative_map = nil) = Coord.new(relative_map || @map, x_range.max, @map.last.find_index('.'))
  def left_door(relative_map = nil) = Coord.new(relative_map || @map, @map.find_index { |row| row.first == '.' }, y_range.min)
  def right_door(relative_map = nil) = Coord.new(relative_map || @map, @map.find_index { |row| row.last == '.' }, x_range.max)

  def distance(from, to)
    @door_to_door[from][to]
  end
end
