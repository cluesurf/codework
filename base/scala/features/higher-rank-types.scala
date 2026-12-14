def applyToBoth(
    transform: [A] => List[A] => Int,
    numbers: List[Int],
    words: List[String],
): (Int, Int) =
  (transform(numbers), transform(words))

@main def run(): Unit =
  val listLength: [A] => List[A] => Int = [A] => (items: List[A]) => items.length
  println(applyToBoth(listLength, List(1, 2, 3), List("a", "b")))
