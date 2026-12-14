defmodule Exceptions do
  def parse_positive!(text) do
    value = String.to_integer(text)
    if value <= 0, do: raise(ArgumentError, "expected a positive integer")
    value
  end

  def safe_positive(text) do
    parse_positive!(text)
  rescue
    ArgumentError -> 0
  end
end
