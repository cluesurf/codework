pub struct Concat {
  pub fn main(_args :: [String]) -> u8 {
    first = "Ada"
    last = "Lovelace"
    full_name = first <> " " <> last
    full_name |> IO.puts()
    0
  }
}
