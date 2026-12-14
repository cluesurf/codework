// `gleam lsp` runs the built-in language server directly from the Gleam CLI,
// reporting hover signature `pub fn greet(name: String) -> String` and go-to-definition.
import gleam/io

pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn main() -> Nil {
  io.println(greet("Ada"))
}
