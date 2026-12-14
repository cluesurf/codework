defmodule CounterActor do
  def start(initial \\ 0) do
    spawn(fn -> loop(initial) end)
  end

  defp loop(count) do
    receive do
      :increment ->
        loop(count + 1)

      {:get_count, caller} ->
        send(caller, {:count, count})
        loop(count)
    end
  end

  def demo do
    actor = start()
    send(actor, :increment)
    send(actor, :increment)
    send(actor, {:get_count, self()})

    receive do
      {:count, value} -> value
    end
  end
end
