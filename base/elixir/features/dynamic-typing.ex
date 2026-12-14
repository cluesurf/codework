defmodule DynamicTyping do
  def dynamic_sequence do
    slot = 10
    sum = slot + 5
    slot = "ten"
    length = String.length(slot)
    [sum, length]
  end
end
