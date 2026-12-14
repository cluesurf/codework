defmodule TrailingCommas do
  def colors do
    [
      "red",
      "green",
      "blue",
    ]
  end

  def join_two(options) do
    first = Keyword.fetch!(options, :first)
    second = Keyword.fetch!(options, :second)
    "#{first}-#{second}"
  end

  def demo do
    pair = [
      first: "red",
      second: "blue",
    ]

    {length(colors()), join_two(pair)}
  end
end
