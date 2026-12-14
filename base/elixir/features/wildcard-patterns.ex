defmodule WildcardPatterns do
  def middle({_, y, _}), do: y

  def examples do
    {middle({1, 42, 9}), middle({"a", "b", "c"})}
  end
end
