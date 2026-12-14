defmodule Destructuring do
  def unpack do
    %{x: x, y: y} = %{x: 3, y: 4}
    {name, score} = {"Ada", 42}
    {x, y, name, score}
  end
end
