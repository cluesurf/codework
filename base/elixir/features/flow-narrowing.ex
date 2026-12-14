defmodule FlowNarrowing do
  @spec measure(String.t() | number()) :: number()
  def measure(value) do
    cond do
      is_binary(value) -> String.length(value)
      is_number(value) -> value
    end
  end

  def examples do
    {measure("ada"), measure(42)}
  end
end
