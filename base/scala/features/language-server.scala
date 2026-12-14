// Metals (the official Scala LSP server) provides hover signature
// (name: String) => String and go-to-definition for greet.
def greet(name: String): String =
  s"Hello, $name!"

@main def run(): Unit =
  println(greet("Ada"))
