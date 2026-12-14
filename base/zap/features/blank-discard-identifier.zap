pub struct Discard {
  pub fn second_value(pair :: {i64, i64}) -> i64 {
    {_, second} = pair
    second
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{second_value({10, 42})}" |> IO.puts()
    0
  }
}
