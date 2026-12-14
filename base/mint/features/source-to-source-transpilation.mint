// `mint build` transpiles this typed module directly into readable JavaScript.
module Greeter {
  fun greet (name : String) : String {
    "Hello, #{name}!"
  }

  fun run : String {
    greet("Ada")
  }
}
