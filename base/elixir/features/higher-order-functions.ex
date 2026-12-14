defmodule HigherOrderFunctions do
  def apply_twice(fun, value), do: fun.(fun.(value))

  def result do
    apply_twice(fn x -> x + 3 end, 4)
  end
end
