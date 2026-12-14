# Cross-compile from one host with no external sysroot:
# zap build --target=x86_64-linux
# zap build --target=aarch64-macos
pub struct Hello {
  pub fn main(_args :: [String]) -> u8 {
    "Hello, Ada!" |> IO.puts()
    0
  }
}
