import chisel3._

def greet(name: String, punctuation: String = "!"): String =
  s"Hello, $name$punctuation"

val exclaim: String = greet("Ada")
val ask: String = greet("Ada", "?")
