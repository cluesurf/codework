import scala.ref.WeakReference

case class Node(label: String)

@main def run(): Unit =
  var strong: Option[Node] = Some(Node("cache"))
  val weakNode = WeakReference(strong.get)
  println(weakNode.get)
  strong = None
  System.gc()
  println(weakNode.get)
