def threadedSum(left: List[Int], right: List[Int]): Int =
  val slots = new Array[Int](2)
  val first = new Thread(() => slots(0) = left.sum)
  val second = new Thread(() => slots(1) = right.sum)
  first.start()
  second.start()
  first.join()
  second.join()
  slots(0) + slots(1)

@main def run(): Unit =
  println(threadedSum(List(1, 2, 3), List(4, 5, 6)))
