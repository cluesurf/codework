defmodule HotWorker do
  # Reloading HotWorker with @step 10 switches running loops on __MODULE__.loop/1.
  @step 1

  def start(initial \\ 5) do
    spawn(fn -> loop(initial) end)
  end

  def loop(count) do
    receive do
      {:step, caller} ->
        next_count = count + @step
        send(caller, {:count, next_count})
        __MODULE__.loop(next_count)

      :stop ->
        :ok
    end
  end
end
