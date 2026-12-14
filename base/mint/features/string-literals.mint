module Strings {
  fun checkGreeting : Tuple(String, Bool) {
    let greeting = "Hello, \"world\"\n"
    let endsWithLineFeed = String.endsWith("\n", greeting)
    {greeting, endsWithLineFeed}
  }
}
