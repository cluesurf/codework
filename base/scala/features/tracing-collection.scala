import java.lang.ref.WeakReference

class Node(val value: String, var next: Option[Node] = None)

def makeOrphanCycle(): WeakReference[Node] =
  val orphanA = new Node("a")
  val orphanB = new Node("b", Some(orphanA))
  orphanA.next = Some(orphanB)
  new WeakReference(orphanA)

@main def run(): Unit =
  val head = new Node("head", Some(new Node("middle", Some(new Node("tail")))))
  val weakOrphan = makeOrphanCycle()
  System.gc()
  val tailLabel = head.next.flatMap(_.next).map(_.value).getOrElse("")
  println(s"tail=$tailLabel orphanAlive=${weakOrphan.get() != null}")
