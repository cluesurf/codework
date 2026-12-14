defmodule StructuredConcurrency do
  def scoped_sum do
    first = Task.async(fn -> 2 * 21 end)
    second = Task.async(fn -> 1 + 1 end)

    [first, second]
    |> Task.await_many()
    |> Enum.sum()
  end
end
