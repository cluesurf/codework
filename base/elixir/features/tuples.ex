defmodule Tuples do
  def inspect_pair do
    pair = {"Ada", 1843}
    {elem(pair, 0), elem(pair, 1)}
  end
end
