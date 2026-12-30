require './room'

class RecursiveRoom < Room
  def side_to_side_distances
    @side_to_side_distances ||= begin
      result = Hash.new { |h, k| h[k] = Hash.new }

      # distances_from_up = init_distances
      # fill_out_distance_from(up_door(distances_from_up))
      # result[:U][:L] = result[:L][:U] = left_door(distances_from_up).position
      # result[:U][:D] = result[:D][:U] = down_door(distances_from_up).position
      # result[:U][:R] = result[:R][:U] = right_door(distances_from_up).position
      #
      # distances_from_left = init_distances
      # fill_out_distance_from(left_door(distances_from_left))
      # result[:L][:D] = result[:D][:L] = down_door(distances_from_left).position
      # result[:L][:R] = result[:R][:L] = right_door(distances_from_left).position
      #
      # distances_from_down = init_distances
      # fill_out_distance_from(down_door(distances_from_down))
      # result[:D][:R] = result[:R][:D] = right_door(distances_from_down).position

      result
    end
  end
end
