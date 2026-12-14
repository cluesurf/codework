defmodule WorkStealingTaskScheduler do
  def sum_squares_parallel(limit) do
    1..limit
    |> Task.async_stream(fn index -> index * index end, ordered: false)
    |> Enum.reduce(0, fn {:ok, square}, total -> total + square end)
  end

  def examples do
    {sum_squares_parallel(16), sum_squares_parallel(4)}
  end
end
