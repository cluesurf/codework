defmodule PerProcessIsolatedHeaps do
  def demo do
    parent = self()

    worker_b =
      spawn(fn ->
        receive do
          {:payload, numbers} -> send(parent, {:received, numbers})
        end
      end)

    spawn(fn ->
      numbers = [1, 2, 3]
      send(worker_b, {:payload, numbers})
      _discarded = []
    end)

    receive do
      {:received, numbers} -> numbers
    end
  end
end
