defmodule PatternGuards do
  def compare_pair({x, y}) when x == y, do: "equal"
  def compare_pair({x, y}) when x > y, do: "greater"
  def compare_pair({x, y}) when x < y, do: "less"
end
