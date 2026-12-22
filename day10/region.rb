require 'bigdecimal'
require 'rb_heap'

require './coord'
require './robot'

class Region
  attr_reader :map, :robots

  def initialize(lines)
    @map = lines.map do |line|
      line.chars.map do |cell|
        cell == '@' ? '.' : cell
      end
    end

    @starting_robots = lines
                         .map.with_index do |line, x|
                           line.chars.map.with_index { |cell, y| [x, y, cell] }
                         end
                         .flatten(1)
                         .select { |(_, _, cell)| cell == '@' }
                         .map { |(x, y, _)| Robot.new(Coord.new(@map, x, y)) }

    @robots = @starting_robots.map(&:clone)

    @distances = lines.map do |line|
      line.chars.map do |cell|
        case cell
        when '#' then '#'
        else nil # all '.', '@', and 'S' cells
        end
      end
    end

    lines
      .map.with_index do |row, x|
        row.chars.map.with_index { |cell, y| [x, y, cell] }
      end
      .flatten(1)
      .select { |(_, _, cell)| cell == 'S' }
      .map { |(x, y, _)| fill_out_distance_from(Coord.new(@distances, x, y)) }
  end

  def fill_out_distance_from(coord, distance = 0)
    coord.position = distance
    coord
      .neighbors
      .select { |neighbor| neighbor.position.nil? }
      .each do |neighbor|
        fill_out_distance_from(neighbor, distance + 1)
      end
  end

  def distance(coord)
    Coord.new(@distances, coord.x, coord.y).position
  end

  def safe?(instructions = '')
    base_robots = @starting_robots.map(&:clone)
    base_robots.each do |robot|
      robot.follow instructions
    end
    base_robots.all?(&:safe?)
  end

  def score(robots)
    robots.map(&:shortest_distance_to_shelter) # .sum
  end

  def broadcast(base_instructions, next_instruction)
    base_robots = @starting_robots.map(&:clone)
    base_robots.each do |robot|
      robot.follow base_instructions
    end

    next_robots = base_robots
                    .map(&:clone)
                    .each { |robot| robot.follow next_instruction }

    scores = base_robots
               .zip(next_robots)
               .map do |base_robot, next_robot|
                 [
                   base_robot.shortest_distance_to_shelter,
                   next_robot.shortest_distance_to_shelter,
                 ]
               end

    # print next_robots
    # puts "[#{scores.map { |(base_score, next_score)| base_score - next_score }.join(', ')}]"

    scores
  end

  HeapElement = Data.define(:instructions, :distances) do
    def score
      # distances.reduce(&:*) * instructions.size
      distances.sum
    end

    def to_s
      "\"#{instructions}\" (#{instructions.size}) [#{distances.join(', ')}] -- #{score}"
    end
  end

  def find_broadcast
    best_length = BigDecimal::INFINITY

    candidates = Heap.new { |a, b| a.score < b.score }
    candidates << HeapElement.new('', [-1])

    until candidates.empty?
      candidate = candidates.pop

      next if (candidate.instructions.size + candidate.distances.max) >= best_length

      if candidate.distances.sum.zero?
        best_length = candidate.instructions.size if candidate.instructions.size < best_length
        next
      end

      puts ">>> #{best_length} vs. #{candidate.instructions.size} \"#{candidate.instructions}\""

      opposite = {
        U: 'D',
        D: 'U',
        L: 'R',
        R: 'L',
      }

      opposite
        .keys
        # .reject { |direction| candidate.instructions.end_with? opposite[direction] }
        .reduce({}) do |acc, direction|
          acc[direction] = broadcast(candidate.instructions, direction)
          acc
        end
        .select { |_, distance_pairs| distance_pairs.any? { |(base_distance, next_distance)| base_distance > next_distance } }
        # .tap { |results| puts "results: #{results}" }
        .each do |direction, distance_pairs|
          # score = distance_pairs.map(&:last).sum
          # score = distance_pairs.map(&:last).max
          # candidates << HeapElement.new(candidate + direction.to_s, score)
          candidates << HeapElement.new(candidate.instructions + direction.to_s, distance_pairs.map(&:last))
        end

      # puts "#{candidates.size} candidates: #{candidates.peak}"
      # puts candidates.to_a
      # $stdin.gets
    end

    best_length
  end

  def print(local_robots = nil, out = $stdout)
    local_robots ||= robots
    map.each.with_index do |row, x|
      out.puts row.map.with_index { |cell, y| local_robots.find { |robot| robot.coord.x == x && robot.coord.y == y } ? '@' : cell }.join
    end
    local_robots.each.with_index do |robot, i|
      out.puts "#{i}: #{robot}"
    end
  end
end
