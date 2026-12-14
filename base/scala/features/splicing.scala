import scala.quoted.*

object SpliceDemo:
  private def spliceImpl(middle: Expr[List[Int]])(using Quotes): Expr[List[Int]] =
    val items = middle.valueOrAbort
    val elements: List[Expr[Int]] =
      List(Expr(1)) ++ items.map(Expr(_)) ++ List(Expr(5))
    val varargs: Expr[Seq[Int]] = Varargs(elements)
    '{ List($varargs*) }

  inline def spliceList(inline middle: List[Int]): List[Int] =
    ${ spliceImpl('middle) }
// Call SpliceDemo.spliceList(List(2, 3, 4)) -> List(1, 2, 3, 4, 5)
// Call SpliceDemo.spliceList(Nil) -> List(1, 5)
