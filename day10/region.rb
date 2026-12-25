require 'bigdecimal'
require 'rb_heap'

require './candidate'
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

    @starting_robots = lines
                         .map.with_index do |line, x|
                           line.chars.map.with_index { |cell, y| [x, y, cell] }
                         end
                         .flatten(1)
                         .select { |(_, _, cell)| cell == '@' }
                         .map { |(x, y, _)| Robot.new(Coord.new(@map, x, y), @distances) }

    @robots = @starting_robots.map(&:clone)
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
    # @distances[coord.x][coord.y]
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

    # print next_robots
    # puts "[#{scores.map { |(base_score, next_score)| base_score - next_score }.join(', ')}]"

    next_robots
  end

  def robots_after(instructions)
    @starting_robots
      .map(&:clone)
      .each do |robot|
        robot.follow instructions
      end
  end

  def find_broadcast
    memory = Hash.new(BigDecimal::INFINITY)
    best_length = BigDecimal::INFINITY

    candidates = Heap.new { |a, b| a.score < b.score }
    candidates << Candidate.new('', @starting_robots)

    until candidates.empty?
      candidate = candidates.pop

      memory[candidate.coords] = candidate.instructions.size + candidate.score

      next if (candidate.instructions.size + candidate.distances.max) >= best_length

      if candidate.score.zero?
        puts "SOLUTION: #{candidate}"
        best_length = candidate.instructions.size if candidate.instructions.size < best_length
        puts "best length: #{best_length}"
        next
      end

      puts ">>> #{best_length} vs. #{candidate.instructions.size} \"#{candidate.instructions}\""

      [:U, :L, :D, :R]
        .reduce({}) do |acc, direction|
          acc[direction] = robots_after(candidate.instructions + direction.to_s)
          acc
        end
        # reject directions where no robot can move
        .reject { |_, future_robots| candidate.robots.zip(future_robots).all? { |r1, r2| r1.coord == r2.coord } }
        # .tap { |h| puts ">   #{h.keys}" }
        # reject directions that are pure regressions (???) memory has to detect useless backtracking
        .reject { |_, future_robots| candidate.instructions.size + candidate.score > memory[future_robots.map(&:coord)] }
        # .tap { |h| puts ">>  #{h.keys}" }
        .each do |direction, future_robots|
          # score needs to guide towards solutions, something like distances.sum
          candidates << Candidate.new(candidate.instructions + direction.to_s, future_robots)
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
      out.puts(
        row
          .map.with_index do |cell, y|
            case
            when local_robots.find { |robot| robot.coord.x == x && robot.coord.y == y } then '@'
            when cell == '.' then ' '
            when cell == '#' then '▒'
            else '?'
            end
          end
          .join
      )
    end
    local_robots.each.with_index do |robot, i|
      out.puts "#{i}: #{robot}"
    end
  end

  def distance_marker(distance)
    case distance
    when 0..9 then distance.to_s
    when (0+10)..(26+10) then ('a'..'z').to_a[distance - 10]
    when (0+36)..(26+36) then ('A'..'Z').to_a[distance - 36]
    else '.'
    end
  end

  def print_distances(out = $stdout)
    @distances.each do |row|
      out.puts row.map { |cell| cell == '#' ? ' ' : distance_marker(cell) }.join
    end
  end
end
