import scala.collection.mutable.ArrayBuffer

def sumSlice(slice: IndexedSeq[Int]): Int = slice.sum

@main def run(): Unit =
  val values = ArrayBuffer(2, 4, 6)
  val total = sumSlice(values.toIndexedSeq)
  values += 8
  println(s"sum=$total len=${values.length}")
