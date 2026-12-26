Candidate = Data.define(:instructions, :robots) do
  def coords = robots.map(&:coord)
  def distances = robots.map(&:shortest_distance_to_shelter)

  def cost = instructions.size
  def goal = distances.max
  def score = cost + goal

  def to_s
    "\"#{instructions}\" #{coords.join(' | ')} [#{distances.join(', ')}] -- #{cost} + #{goal} = *** #{score} ***"
  end
end
