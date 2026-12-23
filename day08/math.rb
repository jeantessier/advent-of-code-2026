module Math
  def self.quadratic_formula(a, b, c)
    discriminant = b**2 - (4 * a * c)

    case
    when discriminant < 0 then []
    when discriminant > 0 then [((-1 * b) - Math.sqrt(discriminant)) / (2 * a), ((-1 * b) + Math.sqrt(discriminant)) / (2 * a)].sort
    else [(-1 * b) / (2 * a)]
    end
  end

  def self.pos_to_generation(pos, seed_size = 0)
    quadratic_formula(1, 1, -2 * (pos - seed_size)).max&.ceil || 0
  end

  def self.generation_stats(generation, seed_size = 0)
    range_end = seed_size + ((generation**2 + generation) / 2)
    range_start = range_end - generation + 1

    range_start..range_end
  end

  def self.character_at_pos(pos, seed = '')
    generation = pos_to_generation(pos, seed.size)
    until generation.zero?
      stats = generation_stats(generation, seed.size)
      pos = stats.end - pos + generation
      generation = pos_to_generation(pos, seed.size)
    end
    seed[pos - 1]
  end
end
