defmodule UnionTypes do
  @type identifier_value :: integer() | String.t()

  @spec format_id(identifier_value()) :: String.t()
  def format_id(value) when is_integer(value), do: "##{value}"
  def format_id(value) when is_binary(value), do: "@#{value}"

  def examples do
    {format_id(42), format_id("ada")}
  end
end
