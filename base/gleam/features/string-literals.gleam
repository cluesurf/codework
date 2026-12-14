import gleam/string

pub fn greeting() -> String {
  "Hello, \"world\"\n"
}

pub fn inspect_greeting() -> #(String, Int) {
  let text = greeting()
  #(text, string.length(text))
}
