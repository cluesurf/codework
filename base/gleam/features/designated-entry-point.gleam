import gleam/io

// `gleam run` starts execution at `pub fn main()` in the package root module.
pub fn status() -> String {
  "ready"
}

pub fn main() -> Nil {
  io.println(status())
}
