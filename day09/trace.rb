require './coord'

# Handles tile types and connectivity logic
class Trace
  attr_reader :coord

  TOP_LEFT = '┘'
  TOP_BOTTOM = '│'
  TOP_RIGHT = '└'

  LEFT_RIGHT = '─'
  LEFT_BOTTOM = '┐'

  BOTTOM_RIGHT = '┌'

  BROKEN = '?'
  OBSTRUCTION = '▒'

  def initialize(coord)
    @coord = coord
  end

  def tile = coord.tile
  def tile=(new_tile)
    coord.tile = new_tile
  end

  def up = Trace.new(coord.up)
  def left = Trace.new(coord.left)
  def down = Trace.new(coord.down)
  def right = Trace.new(coord.right)

  def connectable_neighbors
    case tile
    when TOP_LEFT then [up, left]
    when TOP_BOTTOM then [up, down]
    when TOP_RIGHT then [up, right]
    when LEFT_RIGHT then [left, right]
    when LEFT_BOTTOM then [left, down]
    when BOTTOM_RIGHT then [down, right]
    when BROKEN then [up, left, down, right]
    else []
    end
  end

  def free_neighbors
    result = []

    case tile
    when TOP_LEFT
      result << up if free_to_top?
      result << left if free_to_left?
    when TOP_BOTTOM
      result << up if free_to_top?
      result << down if free_to_bottom?
    when TOP_RIGHT
      result << up if free_to_top?
      result << right if free_to_right?
    when LEFT_RIGHT
      result << left if free_to_left?
      result << right if free_to_right?
    when LEFT_BOTTOM
      result << left if free_to_left?
      result << down if free_to_bottom?
    when BOTTOM_RIGHT
      result << down if free_to_bottom?
      result << right if free_to_right?
    when BROKEN
      result << up if free_to_top?
      result << left if free_to_left?
      result << down if free_to_bottom?
      result << right if free_to_right?
    end

    result
  end

  CONNECTORS = [TOP_LEFT, TOP_BOTTOM, TOP_RIGHT, LEFT_RIGHT, LEFT_BOTTOM, BOTTOM_RIGHT]

  def connector? = CONNECTORS.include?(tile)
  def broken? = tile == BROKEN

  def connected_to_top? = BOTTOM_CONNECTORS.include?(coord.up&.tile)
  def connected_to_left? = RIGHT_CONNECTORS.include?(coord.left&.tile)
  def connected_to_bottom? = TOP_CONNECTORS.include?(coord.down&.tile)
  def connected_to_right? = LEFT_CONNECTORS.include?(coord.right&.tile)

  def connection_number
    [
      connected_to_top?,
      connected_to_left?,
      connected_to_bottom?,
      connected_to_right?,
    ].select { it }.size
  end

  TOP_CONNECTORS = [TOP_LEFT, TOP_BOTTOM, TOP_RIGHT]
  LEFT_CONNECTORS = [TOP_LEFT, LEFT_RIGHT, LEFT_BOTTOM]
  BOTTOM_CONNECTORS = [LEFT_BOTTOM, TOP_BOTTOM, BOTTOM_RIGHT]
  RIGHT_CONNECTORS = [TOP_RIGHT, LEFT_RIGHT, BOTTOM_RIGHT]

  def can_connect_to_top? = ([BROKEN] + BOTTOM_CONNECTORS).include?(coord.up&.tile)
  def can_connect_to_left? = ([BROKEN] + RIGHT_CONNECTORS).include?(coord.left&.tile)
  def can_connect_to_bottom? = ([BROKEN] + TOP_CONNECTORS).include?(coord.down&.tile)
  def can_connect_to_right? = ([BROKEN] + LEFT_CONNECTORS).include?(coord.right&.tile)

  def connection_potential
    [
      can_connect_to_top?,
      can_connect_to_left?,
      can_connect_to_bottom?,
      can_connect_to_right?,
    ].select { it }.size
  end

  def free_to_top? = coord.up&.tile == BROKEN
  def free_to_left? = coord.left&.tile == BROKEN
  def free_to_bottom? = coord.down&.tile == BROKEN
  def free_to_right? = coord.right&.tile == BROKEN

  def freedom_potential
    [
      free_to_top?,
      free_to_left?,
      free_to_bottom?,
      free_to_right?,
    ].select { it }.size
  end

  COMPONENT_TO_MILLIS = {
    TOP_BOTTOM => 2,
    LEFT_RIGHT => 3,
    BOTTOM_RIGHT => 5,
    LEFT_BOTTOM => 7,
    TOP_RIGHT => 11,
    TOP_LEFT => 13,
  }
  COMPONENT_TO_MILLIS.default = 0

  def milliseconds_to_build
    time_to_print = COMPONENT_TO_MILLIS[tile]

    position_factor_parts = [
      1,
      coord.distance_from_top,
      coord.distance_from_left * 1_000,
    ]
    position_factor = position_factor_parts.sum

    time_to_print * position_factor
  end

  def to_s
    tile
  end

  def ==(other)
    coord == other&.coord
  end

  def !=(other)
    coord != other&.coord
  end
end
