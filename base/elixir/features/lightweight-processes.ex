defmodule LightweightProcesses do
  def sum_spawned_products do
    parent = self()
    spawn(fn -> send(parent, {:product, 6 * 7}) end)
    spawn(fn -> send(parent, {:product, 3 * 5}) end)

    first =
      receive do
        {:product, value} -> value
      end

    second =
      receive do
        {:product, value} -> value
      end
    first + second
  end
end
