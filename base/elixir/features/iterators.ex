defmodule Iterators do
  def odd_square_sum(numbers) do
    numbers
    |> Stream.filter(&(rem(&1, 2) != 0))
    |> Stream.map(&(&1 * &1))
    |> Enum.sum()
  end

  def example do
    odd_square_sum([1, 2, 3, 4, 5])
  end
end
