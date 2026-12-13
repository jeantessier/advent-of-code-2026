require './coord'

class Robot
  attr_reader :coord

  def initialize(coord)
    @coord = coord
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
