defmodule StringLiterals do
  def greeting do
    "Hello, \"world\"\n"
  end

  def inspect_greeting do
    text = greeting()
    {text, String.length(text)}
  end
end
