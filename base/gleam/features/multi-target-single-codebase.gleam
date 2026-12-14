// Compile this exact module to both Erlang (BEAM) and JavaScript:
//   gleam run --target erlang
//   gleam run --target javascript
import gleam/io

pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn main() -> Nil {
  io.println(greet("Ada"))
}
