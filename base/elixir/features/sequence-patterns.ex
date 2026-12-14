defmodule SequencePatterns do
  def ends_sum([]), do: 0
  def ends_sum([only]), do: only
  def ends_sum([first | rest]), do: first + last_element(rest)

  defp last_element([last]), do: last
  defp last_element([_head | tail]), do: last_element(tail)
end
