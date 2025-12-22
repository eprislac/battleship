require_relative 'cell'
require_relative 'vessel'
require_relative 'placement'
require 'pry'

# Grid class represents the game grid for placing vessels.
class Grid
  attr_accessor :placements, :rows, :grid, :x_size, :y_size

  LETTER_ARR = ('A'..'Z').to_a

  def initialize(x_size = 10, y_size = 10)
    @rows = []
    @x_size = x_size
    @y_size = y_size
    @x_size.times do
      @rows << columns(@y_size)
    end
    @grid = @rows
  end

  def columns(y_size)
    [].tap do |cols|
      y_size.times { cols << Cell.new }
    end
  end

  # place vessel on the grid at given placement
  # @param vessel [Vessel] the vessel to place
  # @param placement [Placement] the placement details
  def place_vessel(placement)
    set_placement(placement)
    registered_placements << placement
  end

  def registered_placements
    @registered_placements ||= []
  end

  def set_placement(placement)
    vessel = placement.vessel

    case placement.orientation
    when :h
      place_horizontal(vessel, placement.head_x, placement.head_y)
    when :v
      place_vertical(vessel, placement.head_x, placement.head_y)
    else
      raise 'Invalid orientation'
    end
  end

  def place_horizontal(vessel, head_x, head_y)
    (head_x...(head_x + vessel.size)).each do |x|
      @grid[x][head_y].value = vessel.indicator
    end
  end

  def place_vertical(vessel, head_x, head_y)
    (head_y...(head_y + vessel.size)).each do |y|
      @grid[head_x][y].value = vessel.indicator
    end
  end

  # find valid placements for given vessel
  # @param vessel [Vessel] the vessel to place
  # @return [Array] array of valid placements
  def valid_placements(vessel)
    [].tap do |valid_placements|
      (0...@x_size).each do |x|
        (0...@y_size).each do |y|
          %i[h v].each do |orientation|
            placement = Placement.new(vessel, x, y, orientation)
            (valid_placements << placement) if placement_valid?(placement)
          end
        end
      end
    end
  end

  # check if placement is valid
  # @param placement [Placement] the placement to check
  # @return [Boolean] true if valid, false otherwise
  def placement_valid?(placement)
    return false if registered_placements.any? do |reg_placement|
      reg_placement.vessel.type == placement.vessel.type
    end

    if placement.orientation == :h
      return false if placement.head_x + placement.vessel.size > y_size

      (placement.head_x...(placement.head_x + placement.vessel.size)).each do |x|
        return false unless @grid[x][placement.head_y].open?
      end
    else # orientation == :v
      return false if placement.head_y + placement.vessel.size > x_size

      (placement.head_y...(placement.head_y + placement.vessel.size)).each do |y|
        return false unless @grid[placement.head_x][y].open?
      end
    end

    true
  end

  # filter available placements from valid placements
  # @param placements [Array] array of valid placements
  # @return [Array] array of available placements
  def available_placements(placements)
    placements.reject do |placement|
      registered_placements.any? do |reg_placement|
        reg_placement.head_x == placement.head_x &&
          reg_placement.head_y == placement.head_y &&
          reg_placement.orientation == placement.orientation
      end
    end
  end

  def draw
    puts "  #{(0...y_size).to_a.join(' ')}"
    (0...x_size).each do |y|
      row_str = "#{LETTER_ARR[y]} "
      (0...y_size).each do |x|
        cell_value = @grid[x][y].value || '.'
        row_str += "#{cell_value} "
      end
      puts row_str
    end
  end
end
