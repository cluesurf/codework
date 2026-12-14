defmodule IsolatedCounter do
  use GenServer

  def start_link(initial \\ 0), do: GenServer.start_link(__MODULE__, initial)
  def increment(pid, delta), do: GenServer.cast(pid, {:increment, delta})
  def current(pid), do: GenServer.call(pid, :current)

  @impl true
  def init(initial), do: {:ok, initial}

  @impl true
  def handle_cast({:increment, delta}, value), do: {:noreply, value + delta}

  @impl true
  def handle_call(:current, _from, value), do: {:reply, value, value}
end
