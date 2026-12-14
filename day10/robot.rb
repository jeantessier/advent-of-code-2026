require './coord'

class Robot
  attr_reader :coord

  def initialize(coord)
    @coord = coord
  end

  def clone
    Robot.new(coord)
  end

  def up
    move_if_possible coord.up
  end

  def down
    move_if_possible coord.down
  end

  def left
    move_if_possible coord.left
  end

  def right
    move_if_possible coord.right
  end

  def move_if_possible(new_coord)
    @coord = new_coord if new_coord && ['.', 'S'].include?(new_coord.position)
  end

  def follow(instructions)
    instructions.to_s.chars.each do |instruction|
      case instruction
      when 'U' then up
      when 'D' then down
      when 'L' then left
      when 'R' then right
      when :U then up
      when :D then down
      when :L then left
      when :R then right
      end
    end
  end

  def shortest_distance_to_shelter
    coord
      .paths_to_shelter
      .map(&:size)
      .min
  end

  def safe? = coord.position == 'S'

  def to_s = "#{coord} #{safe? ? '' : 'NOT '}safe!"
end
