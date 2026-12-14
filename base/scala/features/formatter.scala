// Format source deterministically with Scalafmt:
// scala-cli fmt formatter.scala
// Rewrites irregular spacing into canonical Scala 3 style below.
def greet(name: String): String =
  s"Hello, $name!"

@main def run(): Unit =
  println(greet("Ada"))
