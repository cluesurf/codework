import chisel3._

object FirstClassDemo {
  val addOne: Int => Int = x => x + 1
  val square: Int => Int = x => x * x
  val pipeline: List[Int => Int] = List(addOne, square)
  val result: Int = pipeline.foldLeft(3)((acc, fn) => fn(acc))
}
