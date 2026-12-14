pub struct IsolatedHeaps {
  pub fn main(_args :: [String]) -> u8 {
    parent = Process.self()
    worker_b = spawn(fn () -> {
      receive {
        {:batch, items} -> send(parent, {:received, items})
      }
    })
    spawn(fn () -> {
      local = [1, 2, 3]
      send(worker_b, {:batch, local})
      _discarded = []
    })
    receive {
      {:received, copy} -> "#{copy}" |> IO.puts()
    }
    0
  }
}
