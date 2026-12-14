import scala.quoted.*

case class Point(x: Int, y: Int)

class GetterProxy(fields: Map[String, Any]) extends Selectable:
  def selectDynamic(name: String): Any = fields(name)

object GetterMacro:
  transparent inline def makeGetters[T](value: T): Any = ${ makeGettersImpl('value) }

  private def makeGettersImpl[T: Type](value: Expr[T])(using Quotes): Expr[Any] =
    import quotes.reflect.*
    val targetType = TypeRepr.of[T]
    val fields = targetType.typeSymbol.caseFields
    val pairs = fields.map { field =>
      val getterName = "get" + field.name.capitalize
      '{ (${Expr(getterName)}, ${Select.unique(value.asTerm, field.name).asExpr}) }
    }
    val refined = fields.foldLeft(TypeRepr.of[GetterProxy]) { (parent, field) =>
      Refinement(parent, "get" + field.name.capitalize, targetType.memberType(field))
    }
    refined.asType match
      case '[r] => '{ GetterProxy(Map(${Varargs(pairs)}*)).asInstanceOf[r] }
// In a caller file: val proxy = GetterMacro.makeGetters(Point(3, 8)); proxy.getX -> 3, proxy.getY -> 8
