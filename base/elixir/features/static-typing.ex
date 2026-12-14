defmodule StaticTyping do
  @spec line_total(integer(), integer()) :: integer()
  def line_total(unit_price, quantity)
      when is_integer(unit_price) and is_integer(quantity) do
    unit_price * quantity
  end

  def example do
    line_total(15, 3)
  end
end
