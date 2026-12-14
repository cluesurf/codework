// Format source files deterministically with `moon fmt`.
pub fn greet(name : String) -> String {
  if name.length() == 0 {
    "Hello!"
  } else {
    "Hello, \{name}!"
  }
}

fn main {
  println(greet("Ada"))
}
