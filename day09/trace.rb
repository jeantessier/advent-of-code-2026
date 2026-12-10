require './coord'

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

  TOP_CONNECTORS = [TOP_LEFT, TOP_BOTTOM, TOP_RIGHT]
  LEFT_CONNECTORS = [TOP_LEFT, LEFT_RIGHT, LEFT_BOTTOM]
  BOTTOM_CONNECTORS = [LEFT_BOTTOM, TOP_BOTTOM, BOTTOM_RIGHT]
  RIGHT_CONNECTORS = [TOP_RIGHT, LEFT_RIGHT, BOTTOM_RIGHT]

  def initialize(coord)
    @coord = coord
  end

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
    time_to_print = COMPONENT_TO_MILLIS[coord.tile]

    position_factor_parts = [
      1,
      coord.distance_from_top,
      coord.distance_from_left * 1_000,
    ]
    position_factor = position_factor_parts.sum

    time_to_print * position_factor
  end

  def to_s
    coord.tile
  end
end
