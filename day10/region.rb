require './coord'
require './robot'

class Region
  attr_reader :map, :robots

  def initialize(lines)
    @map = lines
             .map do |line|
               line.chars.map do |cell|
                 cell == '@' ? '.' : cell
               end
             end

    @robots = lines
                .map.with_index { |line, x| line.chars.map.with_index { |cell, y| [x, y, cell] } }.flatten(1)
                .select { |(_, _, cell)| cell == '@' }
                .map { |(x, y, _)| Robot.new(Coord.new(@map, x, y)) }
  end

  def safe? = robots.all?(&:safe?)

  def print(out = $stdout)
    map.each.with_index do |row, x|
      out.puts row.map.with_index { |cell, y| robots.find { |robot| robot.coord.x == x && robot.coord.y == y } ? '@' : cell }.join
    end
    robots.each.with_index do |robot, i|
      out.puts "#{i}: #{robot}"
    end
  end
end
