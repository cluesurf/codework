defmodule Slices do
  def middle_sum(items) do
    items
    |> Enum.slice(1..3)
    |> Enum.sum()
  end

  def example do
    middle_sum([10, 20, 30, 40, 50])
  end
end
