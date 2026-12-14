import chisel3._

def largest[T: Ordering](first: T, second: T): T = {
  val ord = implicitly[Ordering[T]]
  if (ord.gt(first, second)) first else second
}

val maxNum: Int = largest(7, 12)
val maxWord: String = largest("apple", "pear")
