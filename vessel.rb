# Vessel class
class Vessel
  TYPES = {
    patrol: { size: 2, indicator: 'P'.freeze },
    destroyer: { size: 3, indicator: 'D'.freeze },
    submarine: { size: 3, indicator: 'S'.freeze },
    battleship: { size: 4, indicator: 'B'.freeze },
    carrier: { size: 5, indicator: 'C'.freeze }
  }.freeze

  attr_accessor :type, :size, :indicator

  def initialize(type = 'patrol')
    @type = type
    @size = TYPES[type.to_sym][:size]
    @indicator = TYPES[type.to_sym][:indicator]
  end
end
