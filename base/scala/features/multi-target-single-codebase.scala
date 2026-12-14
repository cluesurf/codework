// Compile the same Scala 3 file to JVM, JavaScript, and Native:
// scala-cli run multi-target-single-codebase.scala
// scala-cli --power run --js multi-target-single-codebase.scala
// scala-cli --power run --native multi-target-single-codebase.scala
def greet(name: String): String =
  s"Hello, $name!"

@main def run(): Unit =
  println(greet("Ada"))
