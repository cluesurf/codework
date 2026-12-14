defmodule MultilineStrings do
  def address do
    "Line 1
Line 2"
  end

  def line_count do
    address()
    |> String.split("\n")
    |> length()
  end
end
