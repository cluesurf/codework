defmodule ExpressionOrientedGrammar do
  def parity(number) do
    label = if rem(number, 2) == 0, do: "even", else: "odd"
    label
  end

  def examples do
    {parity(4), parity(7)}
  end
end
