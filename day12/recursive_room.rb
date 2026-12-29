require './coord'

class RecursiveRoom
  attr_reader :name

  def initialize(name, lines)
    @name = name
    @map = lines.map(&:chars)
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
end
