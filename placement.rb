# Placement class definition for a board game
# represents the position and orientation of a vessel on the grid.
class Placement
  VALID_ORIENTATIONS = %i[h v].freeze

  attr_accessor :vessel, :head_x, :head_y, :orientation

  def initialize(vessel, head_x, head_y, orientation)
    @vessel = vessel
    @head_x = head_x
    @head_y = head_y
    @orientation = orientation
    raise 'Invalid orientation' unless VALID_ORIENTATIONS.include?(orientation)
  end
end
