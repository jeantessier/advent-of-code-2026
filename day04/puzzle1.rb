#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/4/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample1.txt', chomp: true)
ANSWER = 16 # (in 109 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 7904 # (in 16,422 ms)

INSTRUCTIONS = 'roygbv'.chars

def prefix_match?(barcode, instructions)
   instructions.chars.zip(barcode.chars).all? { |i, b| i == b || b == '?' }
end

def repeat_match?(barcode, instructions)
  return false if instructions.empty?

  repeat_factor = (barcode.size / instructions.size) + 1
  side_by_side = barcode.chars.zip((instructions * repeat_factor).chars)

  side_by_side.all? { |b, i| b.nil? || b == '?' || b == i }
end

def generate_instructions_for(barcode, prefix = '')
  return unless prefix_match?(barcode, prefix)
  return prefix if repeat_match?(barcode, prefix)

  # Degenerate cases like '???' and '???b???'
  histo = barcode.chars.tally.except('?')
  return 'r' if histo.empty?
  if histo.size == 1
    return histo.keys.first
  end

  # Next position is specified
  next_char = barcode[prefix.size]
  return generate_instructions_for(barcode, prefix + next_char) unless next_char == '?'

  # Next position is a wildcard
  INSTRUCTIONS
    .map { |c| generate_instructions_for barcode, prefix + c }
    .compact
    .min_by(&:size)
end

barcodes = lines

instructions = barcodes.collect do |barcode|
  puts "*** Generating instructions for \"#{barcode}\"..."
  instructions = generate_instructions_for barcode.sub(/\?+$/, '?')
  puts ">>> \"#{instructions}\"..."
  [barcode, instructions]
end

puts

puts "Instructions (#{instructions.size})"
puts '------------'
instructions.each { |bi| puts "#{bi.first}: #{bi.last} (#{bi.last.size})" }
puts

puts "barcodes: #{barcodes.size}"
puts "instructions: #{instructions.size}"
puts

total = instructions.map(&:last).map(&:size).sum

puts "Total: #{total}"
puts 'OK' if total == ANSWER
