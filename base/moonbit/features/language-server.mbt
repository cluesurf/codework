// Run `moon lsp` for hover signatures, diagnostics, and go-to-definition.
// Hovering `greet` reports: fn greet(name : String) -> String
pub fn greet(name : String) -> String {
  "Hello, \{name}!"
}

fn main {
  println(greet("Ada"))
}
