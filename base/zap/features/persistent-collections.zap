pub struct Persistent {
  pub fn main(_args :: [String]) -> u8 {
    base = [1, 2, 3]
    next = base ++ [4]
    "#{base} | #{next}" |> IO.puts()
    0
  }
}
