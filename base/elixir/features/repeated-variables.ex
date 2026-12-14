defmodule RepeatedVariables do
  def same_pair({x, x}), do: true
  def same_pair({_first, _second}), do: false

  def examples do
    {same_pair({7, 7}), same_pair({7, 8})}
  end
end
