// Transpile typed MoonBit directly to readable JavaScript:
//   moon build --target js
pub fn greet(name : String) -> String {
  "Hello, \{name}!"
}

fn main {
  println(greet("Ada"))
}
