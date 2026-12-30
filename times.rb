#!/usr/bin/env ruby

#
# Prints my times to solve puzzles.
#
#     ./times.rb <start> <time to puzzle 1> <time to puzzle 2>
#
# Each date can be ISO 8601: `2026-12-28T11:24:22` or just a time in the current
# date: `20:26:17`.
#

require 'time'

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

timestamps = ARGV.map { |s| DateTime.iso8601 s }

labels = timestamps
  .map { |timestamp| timestamp.to_time.to_i - timestamps.first.to_time.to_i }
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
