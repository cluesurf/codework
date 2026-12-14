import scala.compiletime.constValue
import scala.compiletime.ops.int.*

type Factorial[N <: Int] <: Int = N match
  case 0 => 1
  case S[n] => S[n] * Factorial[n]

val FACT_6: Int = constValue[Factorial[6]]

@main def run(): Unit =
  println(FACT_6)
