//> using dep org.scala-lang::scala3-tasty-inspector:3.3.4
import scala.annotation.StaticAnnotation
import scala.quoted.*
import scala.tasty.inspector.*

class Route(val path: String) extends StaticAnnotation

class Api:
  @Route("/health")
  def healthCheck(): String = "ok"

class RouteInspector extends Inspector:
  def inspect(using Quotes)(tastys: List[Tasty[quotes.type]]): Unit =
    import quotes.reflect.*
    for _ <- tastys.headOption do
      val method = Symbol.requiredClass("Api").declaredMethod("healthCheck").head
      for annotation <- method.annotations do
        annotation match
          case Apply(Select(New(tree), _), List(Literal(StringConstant(path))))
              if tree.tpe.typeSymbol.name == "Route" =>
            println(path)
          case _ => ()
