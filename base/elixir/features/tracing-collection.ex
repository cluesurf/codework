defmodule TracingCollection do
  def demo do
    head = %{value: "head", next: %{value: "middle", next: %{value: "tail", next: nil}}}

    orphan =
      spawn(fn ->
        _garbage = Enum.to_list(1..10_000)
      end)

    monitor = Process.monitor(orphan)

    receive do
      {:DOWN, ^monitor, :process, ^orphan, _reason} -> :ok
    end

    :erlang.garbage_collect(self())
    head.next.next.value
  end
end
