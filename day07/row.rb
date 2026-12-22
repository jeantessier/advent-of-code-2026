class Row
  attr_reader :coefficients, :x, :y

  COORD_REGEX = /(?<name>\w+) is at (?<x>\d+),(?<y>\d+)/
  MOVE_REGEX = /(?<name>\w+) is (?<x>[+-]\d+),(?<y>[+-]\d+) from (?<other>\w+)/
  BETWEEN_REGEX = /(?<name>\w+) is between (?<loc1>\w+) and (?<loc2>\w+)/

  def self.from(line)
    case
    when match = line.match(COORD_REGEX)
      Row.new({ match[:name].to_sym => 1 }, match[:x].to_i, match[:y].to_i)
    when match = line.match(MOVE_REGEX)
      Row.new({ match[:name].to_sym => 1, match[:other].to_sym => -1 }, match[:x].to_i, match[:y].to_i)
    when match = line.match(BETWEEN_REGEX)
      Row.new({ match[:name].to_sym => 2, match[:loc1].to_sym => -1, match[:loc2].to_sym => -1 })
    else
      raise "Unknown instruction: #{line}"
    end
  end

  def initialize(coefficients, x = 0, y = 0)
    @coefficients = Hash.new(0).merge(coefficients)
    @x = x
    @y = y
  end

  def variables
    coefficients.keys
  end

  def coefficient(variable)
    coefficients[variable]
  end

  def *(r)
    Row.new(coefficients.transform_values { |v| v * r }, x * r, y * r)
  end

  def +(other)
    Row.new(coefficients.merge(other.coefficients) { |_, v1, v2| v1 + v2 }, x + other.x, y + other.y)
  end

  def render(variables)
    variables.map { |variable| "#{variable}:#{coefficient(variable)}" }.join('   ') + "   |   #{x}   #{y}"
  end
end
