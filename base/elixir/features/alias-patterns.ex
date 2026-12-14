defmodule AliasPatterns do
  def inspect_pair({x, y} = whole) do
    {x + y, whole}
  end

  def examples do
    {inspect_pair({3, 7}), inspect_pair({0, 5})}
  end
end
