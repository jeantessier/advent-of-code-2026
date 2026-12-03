#!/usr/bin/env ruby

#
# Prints my times to solve puzzles.
#
#     ./times.rb <start> <time to puzzle 1> <time to puzzle 2>
#

SECONDS_PER_SECOND = 1
SECONDS_PER_MINUTE = 60 * SECONDS_PER_SECOND
SECONDS_PER_HOUR = 60 * SECONDS_PER_MINUTE
SECONDS_PER_DAY = 24 * SECONDS_PER_HOUR

COMPONENTS = {
  d: SECONDS_PER_DAY,
  h: SECONDS_PER_HOUR,
  m: SECONDS_PER_MINUTE,
  s: SECONDS_PER_SECOND,
}

timestamps = ARGV
  .map { |s| s.split /:/ }
  .map { |triplet| triplet.map(&:to_i) }
  .map { |triplet| triplet.reduce(0) { |acc, n| (acc * 60) + n } }

labels = timestamps
  .map { |timestamp| timestamp - timestamps.first }
  .map do |delta|
    COMPONENTS.map do |unit, count|
      part = (delta / count) > 0 ? "#{delta / count}#{unit}" : nil
      delta = delta % count
      part
    end
    .compact
    .join(' ')
  end

puts labels
