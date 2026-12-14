def firstEvenNaturals(count: Int): List[Int] =
  LazyList.from(1)
    .filter(_ % 2 == 0)
    .take(count)
    .toList

@main def run(): Unit =
  println(firstEvenNaturals(4))
