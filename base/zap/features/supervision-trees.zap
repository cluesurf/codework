pub struct CounterWorker {
  pub fn start_link(initial :: i64) -> Pid {
    spawn(fn () -> loop(initial))
  }

  fn loop(count :: i64) -> Nil {
    receive {
      :crash -> panic("worker failure")
      {:get, caller} -> { send(caller, count); loop(count) }
    }
  }
}

pub struct AppSupervisor {
  pub fn start() -> Pid {
    Supervisor.start_link([{CounterWorker, 0}], strategy: :one_for_one)
  }
}
