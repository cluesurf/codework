pub struct Processes {
  pub fn main(_args :: [String]) -> u8 {
    parent = Process.self()
    spawn(fn () -> send(parent, {:part, 6 * 7}))
    spawn(fn () -> send(parent, {:part, 3 * 5}))
    a = receive { {:part, v} -> v }
    b = receive { {:part, v} -> v }
    "#{a + b}" |> IO.puts()
    0
  }
}
