# In production OTP clusters, DeltaCrdt automates replication across nodes.
defmodule GrowOnlyCounter do
  def new, do: %{}

  def increment(replica, node_id, delta) do
    Map.update(replica, node_id, delta, &(&1 + delta))
  end

  def merge(left, right) do
    Map.merge(left, right, fn _node_id, first, second -> max(first, second) end)
  end

  def value(replica), do: replica |> Map.values() |> Enum.sum()

  def demo do
    node_a = new() |> increment(:node_a, 3)
    node_b = new() |> increment(:node_b, 4)
    {value(merge(node_a, node_b)), value(merge(node_b, node_a))}
  end
end
