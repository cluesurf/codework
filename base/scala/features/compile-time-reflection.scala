import scala.compiletime.constValueTuple
import scala.deriving.Mirror

case class User(id: Int, name: String)

inline def fieldNames[T](using mirror: Mirror.ProductOf[T]): List[String] =
  constValueTuple[mirror.MirroredElemLabels].toList.map(_.toString)

@main def run(): Unit =
  val names = fieldNames[User]
  println(names)
  println(names.length)
