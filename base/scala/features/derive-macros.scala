import scala.compiletime.constValue
import scala.deriving.Mirror

trait Debug[A]:
  def show(value: A): String

object Debug:
  inline def derived[A <: Product](using mirror: Mirror.ProductOf[A]): Debug[A] =
    val label = constValue[mirror.MirroredLabel]
    new Debug[A]:
      def show(value: A): String =
        value.productIterator.mkString(s"$label(", ", ", ")")

case class User(name: String) derives CanEqual, Debug

@main def run(): Unit =
  val first = User("Ada")
  val second = User("Ada")
  println(first == second)
  println(summon[Debug[User]].show(first))
