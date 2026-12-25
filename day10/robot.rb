require './coord'

class Robot
  attr_reader :coord

  def initialize(coord, distances)
    @coord = coord
    @distances = distances
  end

  def clone
    Robot.new(coord, @distances)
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
    @distances[coord.x][coord.y]
  end

  def instruction_sets_to_shelter
    coord
      .paths_to_shelter
      .map do |path|
        path
          .each_cons(2)
          .map do |coord1, coord2|
            if coord1.x == coord2.x
              coord1.y < coord2.y ? 'R' : 'L'
            else
              coord1.x < coord2.x ? 'D' : 'U'
            end
          end
          .join
      end
  end

  def safe? = coord.position == 'S'

  def to_s = "#{coord} #{safe? ? '' : 'NOT '}safe!"
end
