// Transpile Scala 3 source to JavaScript via Scala.js:
// scala-cli --power package --js source-to-source-transpilation.scala -o greet.js && node greet.js
import scala.scalajs.js.annotation.JSExportTopLevel

@JSExportTopLevel("greet")
def greet(name: String): String =
  s"Hello, $name!"

@main def run(): Unit =
  println(greet("Ada"))
