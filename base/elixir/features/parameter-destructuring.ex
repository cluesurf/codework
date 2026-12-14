defmodule ParameterDestructuring do
  def manhattan(%{x: x, y: y}) do
    abs(x) + abs(y)
  end

  def examples do
    {manhattan(%{x: -3, y: 4}), manhattan(%{x: 0, y: 5})}
  end
end
