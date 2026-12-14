import chisel3._

// Metals LSP provides hover signatures and go-to-definition for Chisel/Scala
object Greeter {
  def greet(name: String): String = s"Hello, $name!"
  val message: String = greet("Ada")
}
