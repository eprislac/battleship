# Cell class represents a single cell in a grid-based game.
class Cell
  attr_accessor :value

  def initialize
    @value = nil
  end

  def open?
    !@value
  end

  def register_hit
    @value = 'X' if @value
  end
end
