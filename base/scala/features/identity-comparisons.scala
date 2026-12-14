case class Node(value: Int)

@main def run(): Unit =
  val first = Node(1)
  val second = Node(1)
  val same = first
  println(s"structural: ${first == second}, ${first == same}")
  println(s"identity: ${first eq same}, ${first eq second}")
