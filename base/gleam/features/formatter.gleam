// `gleam format` rewrites source files deterministically into canonical Gleam style
// and `gleam format --check` verifies formatting in CI.
pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn demo() -> String {
  greet("Ada")
}
