import scala.util.chaining.*

@main def run(): Unit =
  val value = "42"
  val finalValue =
    value.toInt.pipe: value =>
      (value * 2).pipe: value =>
        value
  println(finalValue)
