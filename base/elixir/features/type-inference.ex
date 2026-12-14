defmodule TypeInference do
  def doubled_sum do
    numbers = [1, 2, 3]
    doubled = Enum.map(numbers, &(&1 * 2))
    Enum.sum(doubled)
  end
end
