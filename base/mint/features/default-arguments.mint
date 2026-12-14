module Greetings {
  fun greet (name : String, punctuation : String = "!") : String {
    "Hello, #{name}#{punctuation}"
  }

  fun demo : Tuple(String, String) {
    {greet("Ada"), greet("Ada", "?")}
  }
}
