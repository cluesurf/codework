class Graph:
  class Node(val id: Int)
  def makeNode(id: Int): Node = new Node(id)
  def connect(a: Node, b: Node): String = s"${a.id}-${b.id}"

@main def run(): Unit =
  val g1 = new Graph
  val g2 = new Graph
  println(g1.connect(g1.makeNode(1), g1.makeNode(2)))
  // Compile-time path-dependent error: g1.connect(g1.makeNode(1), g2.makeNode(2))
