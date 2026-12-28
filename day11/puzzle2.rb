#!/usr/bin/env ruby

# Login to https://adventofcode.com/2026/day/11/input to download 'input.txt'.

# lines = readlines
# lines = File.readlines('sample.txt', chomp: true)
# ANSWER = 40 # (in 55 ms)
lines = File.readlines('input.txt', chomp: true)
ANSWER = -1 # (in ? ms)

item_number = 2026

ADD_REGEX = /^acc = acc \+ (?<value>\S+)$/
CONDITIONAL_ADD_REGEX = /^acc = acc \+ (?<value>\S+) if (?<condition>.+)$/
SUBTRACT_REGEX = /^acc = (?<value>\S+) - acc$/
CONDITIONAL_SUBTRACT_REGEX = /^acc = (?<value>\S+) - acc if (?<condition>.+)$/

candidates = lines
                 .reverse
                 .reduce([item_number]) do |location_ids, line|
                   case

                   when match = line.match(ADD_REGEX)
                     puts
                     puts "*** adding #{line}"
                     value = match[:value].to_i
                     next_results = location_ids.map do |y|
                       x = y - value
                       puts "#{y} = **#{x}** + #{value}"
                       x
                     end
                     puts "#{next_results} --> #{location_ids}"
                     next_results

                   when match = line.match(CONDITIONAL_ADD_REGEX)
                     puts
                     puts "*** conditional add #{line}"
                     value = match[:value].to_i
                     next_results = location_ids.map do |y|
                       x = y - value
                       puts "#{y} = **#{x}** + #{value} if #{match[:condition]}"
                       # acc = x
                       # eval(match[:condition]) ? x : y
                       [x, y]
                     end
                     puts "#{next_results} --> #{location_ids}"
                     next_results.flatten

                   when match = line.match(SUBTRACT_REGEX)
                     puts
                     puts "*** subtracting #{line}"
                     value = match[:value].to_i
                     next_results = location_ids.map do |y|
                       x = value - y
                       puts "#{y} = #{value} - **#{x}**"
                       x
                     end
                     puts "#{next_results} --> #{location_ids}"
                     next_results

                   when match = line.match(CONDITIONAL_SUBTRACT_REGEX)
                     puts
                     puts "*** conditional subtract #{line}"
                     value = match[:value].to_i
                     next_results = location_ids.map do |y|
                       x = value - y
                       puts "#{y} = #{value} - **#{x}** if #{match[:condition]}"
                       # acc = x
                       # eval(match[:condition]) ? x : y
                       [x, y]
                     end
                     puts "#{next_results} --> #{location_ids}"
                     next_results.flatten

                   else
                     raise "Unknown instruction: #{line}"
                   end
                 end

puts "Candidates (#{candidates.uniq.size})"
puts '----------'
puts candidates.sort.uniq
puts

location_ids = candidates.select { |acc| eval(lines.join(';')) == item_number }

puts "Location IDs (#{location_ids.uniq.size})"
puts '------------'
puts location_ids.sort.uniq
puts

answer = location_ids.uniq.size

puts "Expected #{ANSWER} and was #{answer}"
puts 'OK' if answer == ANSWER
