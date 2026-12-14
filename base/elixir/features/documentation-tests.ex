# Executed automatically by `mix test` when `doctest MathDoc` is enabled.
defmodule MathDoc do
  @doc """
  Doubles an integer.

  ## Examples

      iex> MathDoc.double(4)
      8

  """
  def double(number), do: number * 2
end

defmodule MathDocTest do
  use ExUnit.Case
  doctest MathDoc
end
