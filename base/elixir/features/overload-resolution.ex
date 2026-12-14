defmodule OverloadResolution do
  def describe(value) when is_integer(value), do: "int: #{value}"
  def describe(value) when is_binary(value), do: "text: #{value}"

  def describe(first, second) when is_integer(first) and is_integer(second) do
    "pair: #{first + second}"
  end

  def examples do
    {describe(42), describe("hi"), describe(3, 4)}
  end
end
