# Compile directly to a standalone native binary: zap build --optimize=release_fast
pub struct Hello {
  pub fn main(_args :: [String]) -> u8 {
    "Hello, Ada!" |> IO.puts()
    0
  }
}
