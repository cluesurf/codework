defmodule Ranges do
  def sum_even_range(first, last, step) do
    Enum.sum(first..last//step)
  end

  def example do
    sum_even_range(2, 10, 2)
  end
end
