trait Format[T]:
  def label: String

trait LowPriorityFormat:
  given fallback[T]: Format[T] with
    def label: String = "generic"

object Format extends LowPriorityFormat:
  given intFormat: Format[Int] with
    def label: String = "int"

def formatValue[T](value: T)(using format: Format[T]): String = format.label

@main def run(): Unit =
  println(formatValue(42))
  println(formatValue(true))
