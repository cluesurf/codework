defmodule DefaultArguments do
  def greet(name, punctuation \\ "!") do
    "Hello, #{name}#{punctuation}"
  end

  def examples do
    {greet("Ada"), greet("Ada", "?")}
  end
end
