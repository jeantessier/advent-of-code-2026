#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/4/input to download 'input.txt'.

# lines = readlines
lines = File.readlines('sample1.txt', chomp: true)
ANSWER = 16 # (in 52 ms)
# lines = File.readlines('input.txt', chomp: true)
# ANSWER = 7904 # (in 109 ms)

def analyze(barcode, offset = 0)
  barcode
    .chars
    .map.with_index { |c, i| [c, i + offset] }
    .reject { |ci| ci.first == '?' }
    .reduce(Hash.new { |h, k| h[k] = Array.new }) do |acc, ci|
      acc[ci.first] << ci.last
      acc
    end
end

def match?(barcode, size)
  analysis = analyze(barcode)

  return true if analysis.empty?
  return false if analysis.size > size

  modulos = analysis.map { |k, v| v.map { |pos| pos % size }.uniq }.flatten

  modulos.uniq == modulos
end

def find_shortest(barcode)
  (1..(barcode.size)).find do |size|
    match?(barcode, size)
  end
end

barcodes = lines

instructions = barcodes.collect do |barcode|
  puts "*** Finding shortest for \"#{barcode}\"..."
  size = find_shortest barcode
  puts ">>> \"#{size}\"..."
  [barcode, size]
end

puts

puts "Instructions (#{instructions.size})"
puts '------------'
instructions.each { |bi| puts "#{bi.first}: #{bi.last}" }
puts

puts "barcodes: #{barcodes.size}"
puts "instructions: #{instructions.size}"
puts

total = instructions.map(&:last).sum

puts "Expected #{ANSWER} and was #{total}"
puts 'OK' if total == ANSWER
