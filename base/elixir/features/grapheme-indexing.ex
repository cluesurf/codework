defmodule GraphemeIndexing do
  def inspect_word do
    word = "ca\u{0301}fe\u{0301}"
    {String.length(word), String.at(word, 1)}
  end
end
