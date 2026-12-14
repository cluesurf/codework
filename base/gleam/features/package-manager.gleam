// gleam.toml:
//   name = "hello_demo"
//   version = "0.1.0"
//   [dependencies]
//   gleam_stdlib = ">= 0.44.0 and < 2.0.0"
//
// Fetch from Hex and compile cleanly with: gleam deps download && gleam build
import gleam/io

pub fn main() -> Nil {
  io.println("hello_demo ready")
}
