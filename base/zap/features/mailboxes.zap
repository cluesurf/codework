pub struct Mailbox {
  fn drain(0, acc :: [i64]) -> [i64] { List.reverse(acc) }
  fn drain(remaining :: i64, acc :: [i64]) -> [i64] {
    receive {
      {_tag, value} -> drain(remaining - 1, [value | acc])
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    parent = Process.self()
    worker = spawn(fn () -> send(parent, drain(3, [])))
    send(worker, {"first", 1})
    send(worker, {"second", 2})
    send(worker, {"third", 3})
    receive { items -> "#{items}" |> IO.puts() }
    0
  }
}
