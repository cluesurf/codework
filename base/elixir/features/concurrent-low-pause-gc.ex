defmodule ConcurrentLowPauseGc do
  def run_alongside_worker do
    {:ok, counter} = Agent.start_link(fn -> 0 end)

    worker =
      Task.async(fn ->
        for _ <- 1..1_000, do: Agent.update(counter, &(&1 + 1))
      end)

    for id <- 1..100_000 do
      _session = %{id: id, active: true}
    end

    :erlang.garbage_collect(self())
    Task.await(worker)
    total = Agent.get(counter, & &1)
    Agent.stop(counter)
    total
  end
end
