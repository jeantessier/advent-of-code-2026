require './point'
require './rule'

class Engine
  attr_reader :cache, :rules

  COORD_REGEX = /(?<name>\w+) is at (?<x>\d+),(?<y>\d+)/
  MOVE_REGEX = /(?<name>\w+) is (?<x>[+-]\d+),(?<y>[+-]\d+) from (?<other>\w+)/
  BETWEEN_REGEX = /(?<name>\w+) is between (?<loc1>\w+) and (?<loc2>\w+)/

  def initialize(lines)
    @cache = {}
    @rules = Hash.new { |h, k| h[k] = Array.new }

    lines.each do |line|
      case
      when match = line.match(COORD_REGEX)
        name = match[:name].to_sym
        coord = Point.new(match[:x].to_i, match[:y].to_i)

        @cache[name] = coord
      when match = line.match(MOVE_REGEX)
        name = match[:name].to_sym
        coord = Point.new(match[:x].to_i, match[:y].to_i)
        other = match[:other].to_sym

        @rules[name] << Rule.new(name, line, @cache, [other], -> point { point + coord })
        @rules[other] << Rule.new(other, line, @cache, [name], -> point { point - coord })
      when match = line.match(BETWEEN_REGEX)
        name = match[:name].to_sym
        loc1 = match[:loc1].to_sym
        loc2 = match[:loc2].to_sym

        @rules[name] << Rule.new(name, line, @cache, [loc1, loc2], -> loc1, loc2 { (loc1 + loc2) / 2 })
        @rules[loc1] << Rule.new(loc1, line, @cache, [name, loc2], -> point, loc2 { (point * 2) - loc2 })
        @rules[loc2] << Rule.new(loc2, line, @cache, [name, loc1], -> point, loc1 { (point * 2) - loc1 })
      else
        raise "Unknown instruction: #{line}"
      end
    end
  end

  def unresolved_rules = @rules.reject { |name, _| @cache[name] }.values.flatten
  def unresolved_rules_requirements = unresolved_rules.map(&:dependency_names).flatten.uniq
  def resolved_requirements = unresolved_rules_requirements & @cache.keys
  def resolvable_rules = unresolved_rules.select(&:resolvable?)

  def resolve
    @rules
      .reject { |name, _| @cache[name] }
      .select do |name, rules|
        # puts ">>  #{name} -- #{rules.map(&:dependency_names).flatten.uniq.sort.map { |dependency| "#{dependency}:#{@cache[dependency] ? 'O' : 'X'}" }.join(', ')}" # if name == :X
        rules.any?(&:resolvable?)
      end
      .each do |name, rules|
#         puts ">>> #{name} -- #{rules.size} potentially resolvable names #{rules.map(&:name).sort.join(" ")}"

        values = rules
                   .select(&:resolvable?)
                   .tap { |rules|  }
                   .collect(&:execute)
                   .compact

        @cache[name] = values.first unless values.empty?
      end
  end

  def [](key) = @cache[key.to_sym]
  def keys = @cache.keys.concat(@rules.keys).uniq
  def size = keys.size
end
