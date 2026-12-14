pub struct Hygiene {
  pub macro swap(a, b) {
    quote {
      temp = unquote(a)
      unquote(a) = unquote(b)
      unquote(b) = temp
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    temp = 1
    other = 2
    swap(temp, other)
    "#{temp}, #{other}" |> IO.puts()
    0
  }
}
