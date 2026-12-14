def greet(name: String, punctuation: String = "!"): String =
  s"Hello, $name$punctuation"

@main def run(): Unit =
  println(greet("Ada"))
  println(greet("Ada", "?"))
