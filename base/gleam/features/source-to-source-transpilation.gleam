// Transpile to readable ES module JavaScript (and `.d.ts` definitions):
//   gleam build --target javascript
// Execute the emitted JavaScript with: gleam run --target javascript
import gleam/io

pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn main() -> Nil {
  io.println(greet("Ada"))
}
