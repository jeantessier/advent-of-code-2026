Point = Data.define(:x, :y) do
  def +(other)
    Point.new(x + other.x, y + other.y)
  end

  def -(other)
    Point.new(x - other.x, y - other.y)
  end

  def *(factor)
    Point.new(x * factor, y * factor)
  end

  def /(factor)
    Point.new(x / factor, y / factor)
  end

  def manhattan_distance_to(other)
    (x - other.x).abs + (y - other.y).abs
  end

  def to_s
    "(#{x}, #{y})"
  end
end
