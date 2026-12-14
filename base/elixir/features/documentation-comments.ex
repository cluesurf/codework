defmodule DocumentationComments do
  @moduledoc """
  Arithmetic helpers with structured Elixir documentation attributes.
  """

  @doc """
  Doubles an integer or float.

  ## Parameters

    * `number` - The numeric value to double.

  ## Returns

  Returns `number * 2`.
  """
  @spec double(number()) :: number()
  def double(number) do
    number * 2
  end
end
