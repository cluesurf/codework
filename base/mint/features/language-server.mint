// Run `mint ls` to provide hover types and go-to-definition over LSP.
module Greeter {
  fun greet (name : String) : String {
    "Hello, #{name}!"
  }

  fun demo : String {
    greet("Ada")
  }
}
