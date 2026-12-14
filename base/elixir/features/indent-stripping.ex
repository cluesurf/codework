defmodule IndentStripping do
  def poem do
    """
    first
      second
    """
  end

  def inspect_poem do
    text = poem()
    lines = text |> String.trim_trailing() |> String.split("\n")
    {lines, String.starts_with?(text, "first")}
  end
end
