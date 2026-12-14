defmodule ForComprehensions do
  def even_sum_pairs(first_list, second_list) do
    for x <- first_list, y <- second_list, rem(x + y, 2) == 0 do
      {x, y}
    end
  end

  def example do
    even_sum_pairs([1, 2, 3], [10, 20])
  end
end
