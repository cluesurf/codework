defmodule ProperTailRecursion do
  def sum_to(0, accumulator), do: accumulator

  def sum_to(number, accumulator) when number > 0 do
    sum_to(number - 1, accumulator + number)
  end

  def example do
    sum_to(100_000, 0)
  end
end
