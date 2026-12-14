case class Box[T](value: T)

def sameRuntimeBox(): Boolean =
  val intBox = Box[Int](1)
  val stringBox = Box[String]("a")
  intBox.getClass == stringBox.getClass

@main def run(): Unit =
  println(sameRuntimeBox())
