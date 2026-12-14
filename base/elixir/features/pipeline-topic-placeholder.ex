defmodule PipelineTopicPlaceholder do
  def subtract(left, right), do: left - right

  def remaining_from(amount) do
    amount
    |> then(&subtract(100, &1))
  end

  def demo do
    {remaining_from(10), remaining_from(35)}
  end
end
