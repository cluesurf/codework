# Build a single statically linked executable and inspect dependencies:
# zap build --target=x86_64-linux-musl --static
# file ./zap-out/bin/hello
pub struct Hello {
  pub fn main(_args :: [String]) -> u8 {
    "Hello, Ada!" |> IO.puts()
    0
  }
}
