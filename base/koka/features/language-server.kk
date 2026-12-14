// Start Koka's built-in LSP server: koka --language-server
// Hover on `greet` reports: pub fun greet(name : string) : string
pub fun greet(name : string) : string
  "Hello, " ++ name ++ "!"

pub fun main()
  println(greet("Ada"))
