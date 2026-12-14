// gleam.toml:
//   name = "greet_cli"
//   version = "0.1.0"
//   target = "erlang"
//
// Compile and run the executable package directly with: gleam build && gleam run
import gleam/io

pub fn main() -> Nil {
  io.println("Hello from greet_cli!")
}
