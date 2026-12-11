# Handles navigating the grid
Coord = Data.define(:map, :x, :y) do
  def self.for(map, x, y)
    Coord.new(map, x, y) if (0...(map.size)).include?(x) && (0...(map[x].size)).include?(y)
  end

  def up = Coord.for(map, x - 1, y)
  def down = Coord.for(map, x + 1, y)
  def left = Coord.for(map, x, y - 1)
  def right = Coord.for(map, x, y + 1)

  def distance_from_top = x
  def distance_from_left = y

  def tile = map[x][y]
  def tile=(new_tile)
    map[x][y] = new_tile
  end

  def to_s
    "(#{x}, #{y})"
  end
end

