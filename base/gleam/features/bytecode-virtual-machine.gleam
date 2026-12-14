// Compile to portable BEAM bytecode: gleam build --target erlang
// Execute on the Erlang VM:          gleam run --target erlang
import gleam/io

pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn main() -> Nil {
  io.println(greet("Ada"))
}
