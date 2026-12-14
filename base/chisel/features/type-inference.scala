import chisel3._

object InferenceDemo {
  val values = List(1, 2, 3)
  val doubled = values.map(_ * 2)
  val total = doubled.sum
}
