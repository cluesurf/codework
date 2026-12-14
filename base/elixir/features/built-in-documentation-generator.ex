# Generate HTML documentation with `mix docs` via ExDoc.
defmodule Pricing do
  @doc """
  Computes the price including tax for the given rate.
  """
  @spec add_tax(number(), float()) :: float()
  def add_tax(price, rate) do
    price * (1.0 + rate)
  end
end
