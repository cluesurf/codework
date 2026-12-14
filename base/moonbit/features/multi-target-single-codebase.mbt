// Compile the exact same source tree across ecosystems:
//   moon build --target js
//   moon build --target wasm-gc
//   moon build --target native
pub fn greet(name : String) -> String {
  "Hello, \{name}!"
}

fn main {
  println(greet("Ada"))
}
