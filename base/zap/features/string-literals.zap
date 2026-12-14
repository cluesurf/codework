pub struct Strings {
  pub fn main(_args :: [String]) -> u8 {
    greeting = "Hello, \"world\"\n"
    ends_newline = String.ends_with(greeting, "\n")
    "#{String.length(greeting)}, #{ends_newline}" |> IO.puts()
    0
  }
}
