import chisel3._

object StringLiteralDemo {
  val greeting: String = "Hello, \"world\"\n"
  val endsWithLineFeed: Boolean = greeting.endsWith("\n")
  val hasQuotes: Boolean = greeting.contains("\"world\"")
}
