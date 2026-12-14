import scala.quoted.*

object SwapMacro:
  inline def swap[T](inline first: T, inline second: T): Unit =
    ${ swapImpl('first, 'second) }

  private def swapImpl[T: Type](first: Expr[T], second: Expr[T])(using Quotes): Expr[Unit] =
    import quotes.reflect.*
    val firstRef = first.asTerm.underlyingArgument
    val secondRef = second.asTerm.underlyingArgument
    '{
      val temp: T = $first
      ${ Assign(firstRef, secondRef).asExprOf[Unit] }
      ${ Assign(secondRef, '{ temp }.asTerm).asExprOf[Unit] }
    }
// In a caller file, local `var temp` and `var other` swap without capturing macro `temp`:
// var temp = 1; var other = 9; SwapMacro.swap(temp, other)
