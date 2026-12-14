pub struct Address {
  pub fn label() -> String {
    """
    Line 1
    Line 2
    """
  }

  pub fn main(_args :: [String]) -> u8 {
    label() |> IO.puts()
    0
  }
}
