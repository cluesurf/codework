import scala.quoted.*

object Quotations:
  def topOperator(expr: Expr[Int])(using Quotes): String = expr match
    case '{ ($left: Int) + ($right: Int) } => "op_Addition"
    case '{ ($left: Int) * ($right: Int) } => "op_Multiply"
    case _ => "literal"

  private def buildImpl(using Quotes): Expr[(String, Int)] =
    val quoted: Expr[Int] = '{ ${Expr(2)} + ${Expr(3)} * ${Expr(4)} }
    val operatorName = topOperator(quoted)
    '{ (${Expr(operatorName)}, $quoted) }

  inline def demoQuotation(): (String, Int) = ${ buildImpl }
// Call Quotations.demoQuotation() from another file -> ("op_Addition", 14)
