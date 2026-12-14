pub struct Characters {
  pub fn main(_args :: [String]) -> u8 {
    letter :: u32 = 'A'
    omega :: u32 = 'Ω'
    "#{letter}, #{omega}" |> IO.puts()
    0
  }
}
