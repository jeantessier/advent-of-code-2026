class LargestValueTracker
  attr_reader :value

  def initialize(value = 0)
    @value = value
  end

  def <<(value)
    @value = value if value > @value
  end
end
