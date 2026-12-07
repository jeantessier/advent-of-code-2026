class Graph
  attr_reader :graph, :anchors, :verbose

  LINE_REGEX = /(?<node>\d+)-(?<connections>\d+(,\d+)*)/

  def initialize(lines, **options)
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

    @verbose = options[:verbose]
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
      if verbose
        puts "Histo (#{histo.size})"
        puts '-----'
        histo.sort.each { |count, nodes| puts "#{count} --> #{nodes.sort.join(', ')}" }
        puts
      end

      histo[2]
    end
  end

  def corner_distances
    @corner_distances ||= corners.combination(2).map { |pair| distance *pair }
  end

  def centers
    @center ||= begin
      if verbose
        puts "Corners (#{corners.size})"
        puts '-------'
        puts corners.sort
        puts
      end

      max_distance = corner_distances.max
      distance_to_center = max_distance / 2

      if verbose
        puts 'Corner Distances'
        puts '----------------'
        puts "all: #{corner_distances.sort.join(', ')}"
        puts "max: #{max_distance}"
        puts "to center: #{distance_to_center}"
        puts
      end

      all_nodes_from_corners = corners.reduce({}) do |acc, corner|
        acc[corner] = all_nodes_within_distance_from corner, distance_to_center
        acc
      end

      if verbose
        puts 'All Nodes From Corners'
        puts '----------------------'
        all_nodes_from_corners.each { |corner, nodes| puts "#{corner}: #{nodes.sort.join(', ')}" }
        puts
      end

      all_nodes_from_corners.values.reduce(&:intersection)
    end
  end

  def triangulate(anchors, target)
    if verbose
      puts '*****   *****   *****   *****   *****'
      puts "*****   Triagulating #{target}"
      puts '*****   *****   *****   *****   *****'
      puts
    end

    distances = anchors
                  .keys
                  .reduce({}) do |acc, anchor|
                    acc[anchor] = distance anchor, target
                    acc
                  end

    if verbose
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
    end

    diamonds = anchors
                 .map { |anchor, (x, y)| [x, y, distances[anchor.to_s.to_i]] }
                 .collect { |x, y, distance| all_coordinates_at_distance_from x, y, distance }

    if verbose
      puts 'Diamonds'
      puts '--------'
      diamonds.each { |points| puts points.map { |point| "(#{point.join(', ')})" }.join(' ') }
      puts
    end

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

  def all_nodes_within_distance_from(node, distance)
    result = Set[node]

    distance.times do
      result.merge(result.map { |node| graph[node] }.flatten)
    end

    result
  end

  def all_nodes_at_distance_from(node, distance)
    result = Set[node]
    all_seen_so_far = Set[node]

    distance.times do |i|
      result = result
                 .map { |node| graph[node].reject { |other| all_seen_so_far.include? other } }
                 .flatten
                 .to_set
      all_seen_so_far.merge(result)
    end

    result
  end

  def all_coordinates_at_distance_from(x, y, distance)
    (0..distance)
      .collect do |delta|
        [
          [x + delta, y + (distance - delta)],
          [x + delta, y - (distance - delta)],
          [x - delta, y + (distance - delta)],
          [x - delta, y - (distance - delta)],
        ]
      end
      .flatten(1)
      .uniq
  end

  def to_s
    graph
      .sort
      .map { |node, connections| "#{node} --> #{connections.sort.join(', ')}" }
      .join("\n")
  end
end