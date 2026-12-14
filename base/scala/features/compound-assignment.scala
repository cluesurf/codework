def bumpSlot(counts: Array[Int], getIndex: () => Int): Unit =
  counts(getIndex()) += 5

@main def run(): Unit =
  val counts = Array(10, 20)
  var callCounter = 0
  val getIndex = () =>
    callCounter += 1
    1
  bumpSlot(counts, getIndex)
  println(s"${counts.mkString("[", ", ", "]")} calls=$callCounter")
