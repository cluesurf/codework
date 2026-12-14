import scala.quoted.*

object QuasiquoteDemo:
  private def buildScaledImpl(x: Expr[Int])(using Quotes): Expr[(String, Int)] =
    val scale = 3
    val scaledExpr: Expr[Int] = '{ ${Expr(scale)} * $x }
    val syntaxTree = scaledExpr.show
    '{ (${Expr(syntaxTree)}, $scaledExpr) }

  inline def scaleWithSyntax(inline x: Int): (String, Int) =
    ${ buildScaledImpl('x) }
// Call QuasiquoteDemo.scaleWithSyntax(5) from another file -> ("3.*(5)", 15)
