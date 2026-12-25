Candidate = Data.define(:instructions, :robots) do
  def distances
    robots.map(&:shortest_distance_to_shelter)
  end

  def score
    distances.sum
    # instructions.size + distances.max
  end

  def coords
    robots.map(&:coord)
  end

  def to_s
    "\"#{instructions}\" (#{instructions.size}) [#{distances.join(', ')}] -- #{score}"
  end
end
