require './point'

class Engine
  attr_reader :cache, :explicit_rules, :implicit_rules

  COORD_REGEX = /(?<name>\w+) is at (?<x>\d+),(?<y>\d+)/
  MOVE_REGEX = /(?<name>\w+) is (?<x>[+-]\d+),(?<y>[+-]\d+) from (?<other>\w+)/
  BETWEEN_REGEX = /(?<name>\w+) is between (?<loc1>\w+) and (?<loc2>\w+)/

  def initialize(lines)
    @cache = {}
    @explicit_rules = {}
    @implicit_rules = Hash.new { |h, k| h[k] = Array.new }

    lines.each do |line|
      case
      when match = line.match(COORD_REGEX)
        @cache[match[:name].to_sym] = Point.new(match[:x].to_i, match[:y].to_i)
      when match = line.match(MOVE_REGEX) then
        @explicit_rules[match[:name].to_sym] = -> { self[match[:other].to_sym] + Point.new(match[:x].to_i, match[:y].to_i) }
        @implicit_rules[match[:other].to_sym] << -> { self[match[:name].to_sym] - Point.new(match[:x].to_i, match[:y].to_i) }
      when match = line.match(BETWEEN_REGEX) then
        @explicit_rules[match[:name].to_sym] = -> { (self[match[:loc1].to_sym] + self[match[:loc2].to_sym]) / 2 }
        @implicit_rules[match[:loc1].to_sym] << -> { (self[match[:name].to_sym] * 2) - self[match[:loc2].to_sym] }
        @implicit_rules[match[:loc2].to_sym] << -> { (self[match[:name].to_sym] * 2) - self[match[:loc1].to_sym] }
      end
    end
  end

  def [](key)
    puts "*** looking up #{key} ***"
    $stdin.gets
    @cache[key.to_sym] ||= begin
      puts "   *** cache fault! *** explicit: #{@explicit_rules[key.to_sym]}, implicit: #{@implicit_rules[key.to_sym]} ***"
      @explicit_rules[key.to_sym]&.call || @implicit_rules[key.to_sym].collect { |rule| rule.call }.compact
    end
  rescue => e
    puts "Failed to lookup #{key}: #{e}"
    return nil
  end

  def keys
    @cache.keys.concat(@rules.keys).uniq
  end

  def values
    @values ||= keys.collect { |key| self[key] }.compact
  end

  def size
    keys.size
  end
end
