Coord = Data.define(:map, :x, :y) do
  def x_range
    0...(map.size)
  end

  def y_range
    0...(map.first.size)
  end

  def up
    Coord.new(map:, x: x - 1, y:) if x_range.include?(x - 1)
  end

  def down
    Coord.new(map:, x: x + 1, y:) if x_range.include?(x + 1)
  end

  def left
    Coord.new(map: map, x:, y: y - 1) if y_range.include?(y - 1)
  end

  def right
    Coord.new(map: map, x:, y: y + 1) if y_range.include?(y + 1)
  end

  def position = map[x][y]
  def position=(value)
    map[x][y] = value
  end

  def neighbors
    [
      up, down, left, right
    ].compact
  end

  def paths_to_shelter(path = [])
    return [] if path.include?(self)
    return [path + [self]] if position == 'S'

    neighbors
      .reject { |neighbor| neighbor.position == '#' }
      .reject { |neighbor| path.include? neighbor }
      .map { |neighbor| neighbor.paths_to_shelter(path + [self]) }
      .flatten(1)
  end

  def to_s
    "(#{x}, #{y})"
  end
end
