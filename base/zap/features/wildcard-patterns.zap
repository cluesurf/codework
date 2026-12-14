pub struct Wildcard {
  pub fn middle({_, y, _} :: {i64, i64, i64}) -> i64 {
    y
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{middle({10, 20, 30})}" |> IO.puts()
    0
  }
}
