defmodule GradualTyping do
  def load_raw(true), do: 21
  def load_raw(false), do: "bad"

  @spec double_count(integer()) :: integer()
  def double_count(number) when is_integer(number) do
    number * 2
  end

  def valid_boundary do
    double_count(load_raw(true))
  end
end
