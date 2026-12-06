class Graph
  attr_reader :graph, :anchors

  LINE_REGEX = /(?<node>\d+)-(?<connections>\d+(,\d+)*)/

  def initialize(lines)
    @graph = lines
      .map { |line| line.match LINE_REGEX }
      .compact
      .reduce(Hash.new { |h, k| h[k] = Array.new }) do |acc, match|
        match[:connections]
          .split(',')
          .map(&:to_i)
          .each do |connection|
          acc[match[:node].to_i] << connection
          acc[connection] << match[:node].to_i
        end
      acc
    end
  end

  def size = graph.size

  def histo
    @histo ||= graph.reduce(Hash.new { |h, k| h[k] = Array.new }) do |acc, (node, connections)|
      acc[connections.size] << node
      acc
    end
  end

  def corners
    @corners ||= begin
      puts "Histo (#{histo.size})"
      puts '-----'
      histo
        .sort
        .each { |count, nodes| puts "#{count} --> #{nodes.sort.join(', ')}" }
      puts

      histo[2]
    end
  end

  def centers
    @center ||= begin
      puts "Corners (#{corners.size})"
      puts '-------'
      puts corners.sort
      puts

      corner_distances = corners
                           .combination(2)
                           .map { |pair| distance *pair }

      max_distance = corner_distances.max
      distance_to_center = max_distance / 2

      puts 'Corner Distances'
      puts '----------------'
      puts "all: #{corner_distances.sort.join(', ')}"
      puts "max: #{max_distance}"
      puts "to center: #{distance_to_center}"
      puts

      all_nodes_from_corners = corners.reduce({}) do |acc, corner|
        acc[corner] = all_nodes_within_distance_from corner, distance_to_center
        acc
      end

      puts 'All Nodes From Corners'
      puts '----------------------'
      all_nodes_from_corners.each do |corner, nodes|
        puts "#{corner}: #{nodes.sort.join(', ')}"
      end
      puts

      intersection = all_nodes_from_corners.values.reduce(&:intersection)

      puts 'Intersection'
      puts '------------'
      puts intersection.sort.join(', ')
      puts

      intersection
    end
  end

  def triangulate(anchors, side_length, target, x_range_param = nil, y_range_param = nil)
    puts '*****   *****   *****   *****   *****'
    puts "*****   Triagulating #{target}"
    puts '*****   *****   *****   *****   *****'
    puts

    distances = anchors
                  .keys
                  .reduce({}) do |acc, anchor|
                    acc[anchor] = distance anchor, target
                    acc
                  end

    puts 'Distances'
    puts '---------'
    distances.sort.each { |(anchor, distance)| puts "#{anchor} --> #{target}: #{distance}" }
    puts

    puts 'Equations'
    puts '---------'
    anchors.sort.each do |(anchor, coords)|
      distance = distances[anchor]
      puts "|x - #{coords.first}| + |y - #{coords.last}| = #{distance}"
    end
    puts

    diamonds = anchors
                 .map { |anchor, (x, y)| [x, y, distances[anchor.to_s.to_i]] }
                 .collect do |x, y, distance|
      x_range = x_range_param || ((x-side_length)..(x+side_length))
      y_range = y_range_param || ((y-side_length)..(y+side_length))

      (0..distance).collect do |delta|
        [
          [x + delta, y + (distance - delta)],
          [x + delta, y - (distance - delta)],
          [x - delta, y + (distance - delta)],
          [x - delta, y - (distance - delta)],
        ]
      end
                   .flatten(1)
                   .uniq
                   .select { |point| x_range.include?(point.first) && y_range.include?(point.last) }
    end

    puts 'Diamonds'
    puts '--------'
    diamonds.each { |points| puts points.map { |point| "(#{point.join(', ')})" }.join(' ') }
    puts

    diamonds.reduce(&:intersection)
  end

  def distance(origin, destination)
    result = 0
    nodes = Set[origin]

    until nodes.include?(destination)
      nodes.merge(nodes.map { |node| graph[node] }.flatten)
      result += 1
    end

    result
  end

  def all_nodes_within_distance_from(node, max_distance)
    result = Set[node]
    distance = 0

    while distance < max_distance
      result.merge(result.map { |node| graph[node] }.flatten)
      distance += 1
    end

    result
  end

  def to_s
    graph
      .sort
      .map { |node, connections| "#{node} --> #{connections.sort.join(', ')}" }
      .join("\n")
  end
end