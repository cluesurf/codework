defmodule FirstClassFunctions do
  def add_one(value), do: value + 1
  def square(value), do: value * value

  def apply_all(functions, initial) do
    Enum.reduce(functions, initial, fn function, accumulator ->
      function.(accumulator)
    end)
  end

  def example do
    apply_all([&add_one/1, &square/1], 3)
  end
end
