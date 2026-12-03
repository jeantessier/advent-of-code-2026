Coord = Data.define(:map, :x, :y) do
  def valid?
    (0...map.size).include?(x) && (0...map[x].size).include?(y)
  end

  def to_s
    "(#{x}, #{y})"
  end
end
