require './row'

class AugmentedMatrix
  def initialize
    @rows = []
  end

  def variables
    @rows.reduce(Set.new) { |acc, row| acc.merge(row.variables) }
  end

  def gauss_jordan!
    processed_row_indices = []

    variables.each do |variable|
      row_index = @rows.find_index.with_index { |row, i| !processed_row_indices.include?(i) && !row.coefficient(variable).zero? }
      next if row_index.nil?
      processed_row_indices << row_index

      puts "Normalizing #{variable} (row #{row_index})"

      if @rows[row_index].coefficient(variable) != 1
        scaling_factor = 1.0 / @rows[row_index].coefficient(variable)
        @rows[row_index] = @rows[row_index] * scaling_factor
      end

      @rows.each.with_index do |row, i|
        next if i == row_index
        next if row.coefficient(variable).zero?

        @rows[i] = row + (@rows[row_index] * (-1 * row.coefficient(variable)))
      end
    end
  end

  def x(variable)
    @rows.find { |row| row.coefficient(variable) == 1 }&.x
  end

  def y(variable)
    @rows.find { |row| row.coefficient(variable) == 1 }&.y
  end

  def size
    @rows.size
  end

  def <<(row)
    @rows << row
    self
  end

  def to_s
    @rows.map { |row| row.render(variables) }.join("\n")
  end
end
