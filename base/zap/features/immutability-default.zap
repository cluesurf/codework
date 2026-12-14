pub struct Immutability {
  pub fn main(_args :: [String]) -> u8 {
    base = 10
    next = base + 5
    counter = 0
    counter = counter + 1
    counter = counter + 1
    "#{base}, #{next}, #{counter}" |> IO.puts()
    0
  }
}
