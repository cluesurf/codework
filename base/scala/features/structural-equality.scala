case class Node(label: String, children: List[Int])

@main def run(): Unit =
  val first = Node("a", List(1, 2))
  val second = Node("a", List(1, 2))
  val different = Node("a", List(1, 3))
  println(first == second)
  println(first == different)
