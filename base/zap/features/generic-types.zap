pub struct Generics {
  pub fn first_or_default(items :: [t], fallback :: t) -> t {
    case items {
      [head | _tail] -> head
      [] -> fallback
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    n = first_or_default([10, 20], 0)
    s = first_or_default([], "none")
    "#{n}, #{s}" |> IO.puts()
    0
  }
}
