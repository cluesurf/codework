import chisel3._

object BindingDemo {
  val base = 10
  val next = base + 5
  var counter = 0
  counter += 1
  counter += 1
}
