pub struct Counter {
  fn loop(count :: i64) -> Nil {
    receive {
      :increment -> loop(count + 1)
      {:get_count, caller} -> {
        send(caller, {:count, count})
        loop(count)
      }
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    pid = spawn(fn () -> loop(0))
    send(pid, :increment)
    send(pid, :increment)
    send(pid, {:get_count, Process.self()})
    receive { {:count, n} -> "#{n}" |> IO.puts() }
    0
  }
}
