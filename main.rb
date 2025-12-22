require_relative 'grid'
require_relative 'cell'
require_relative 'vessel'

grid = Grid.new(10, 10)
%w[
  patrol
  destroyer
  submarine
  battleship
  carrier
].each do |type|
  vessel = Vessel.new(type)
  valid = grid.valid_placements(vessel)
  available = grid.available_placements(valid)
  grid.place_vessel(available.sample) unless available.empty?
end

grid.draw
