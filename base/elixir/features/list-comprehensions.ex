defmodule ListComprehensions do
  def even_squares do
    for x <- 1..10, rem(x, 2) == 0, do: x * x
  end
end
