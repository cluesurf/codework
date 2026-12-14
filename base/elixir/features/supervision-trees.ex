defmodule CounterWorker do
  use GenServer

  def start_link(_argument), do: GenServer.start_link(__MODULE__, 0, name: __MODULE__)
  def current, do: GenServer.call(__MODULE__, :current)
  def crash, do: GenServer.cast(__MODULE__, :crash)

  @impl true
  def init(initial), do: {:ok, initial}

  @impl true
  def handle_call(:current, _from, value), do: {:reply, value, value}

  @impl true
  def handle_cast(:crash, _value), do: raise("worker crashed")
end

defmodule CounterSupervisor do
  def start_link do
    Supervisor.start_link([CounterWorker], strategy: :one_for_one)
  end
end
