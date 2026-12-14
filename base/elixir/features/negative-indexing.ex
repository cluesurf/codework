defmodule NegativeIndexing do
  def tail_pair(items) do
    {Enum.at(items, -1), Enum.at(items, -2)}
  end

  def example do
    tail_pair([10, 20, 30, 40, 50])
  end
end
