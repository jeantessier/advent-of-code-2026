require './point'

class Engine
  COORD_REGEX = /(?<name>\w+) is at (?<x>\d+),(?<y>\d+)/
  MOVE_REGEX = /(?<name>\w+) is (?<x>[+-]\d+),(?<y>[+-]\d+) from (?<other>\w+)/
  BETWEEN_REGEX = /(?<name>\w+) is between (?<loc1>\w+) and (?<loc2>\w+)/

  def initialize(lines)
    @cache = {}
    @rules = lines.reduce({}) do |acc, line|
      case
      when match = line.match(COORD_REGEX) then @cache[match[:name].to_sym] = Point.new(match[:x].to_i, match[:y].to_i)
      when match = line.match(MOVE_REGEX) then acc[match[:name].to_sym] = -> { self[match[:other].to_sym] + Point.new(match[:x].to_i, match[:y].to_i) }
      when match = line.match(BETWEEN_REGEX) then acc[match[:name].to_sym] = -> { (self[match[:loc1].to_sym] + self[match[:loc2].to_sym]) / 2 }
      end
      acc
    end
  end

  def [](key)
    @cache[key.to_sym] ||= @rules[key.to_sym].call
  end

  def keys
    @cache.keys.concat(@rules.keys).uniq
  end

  def size
    keys.size
  end
end
