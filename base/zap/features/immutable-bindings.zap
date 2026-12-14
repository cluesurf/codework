pub struct Constants {
  pub fn main(_args :: [String]) -> u8 {
    port = 8080
    next_port = port + 1
    # Reassigning immutable value port = 9090 is rejected in strict mode.
    "#{port}, #{next_port}" |> IO.puts()
    0
  }
}
