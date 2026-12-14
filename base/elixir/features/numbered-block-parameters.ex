defmodule NumberedBlockParameters do
  def transform do
    added = Enum.map([10, 20, 30], &(&1 + 5))
    product = Enum.reduce([2, 3, 4], &(&1 * &2))
    sorted = Enum.sort([["b", 2], ["a", 1], ["c", 3]], &(hd(&1) <= hd(&2)))
    {added, product, sorted}
  end
end
