defmodule LazyStreams do
  def first_even_naturals(count) do
    Stream.iterate(1, &(&1 + 1))
    |> Stream.filter(&(rem(&1, 2) == 0))
    |> Enum.take(count)
  end

  def example do
    first_even_naturals(4)
  end
end
