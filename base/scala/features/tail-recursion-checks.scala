import scala.annotation.tailrec

@tailrec
def factorialTail(n: Int, accumulator: Int): Int =
  if n <= 1 then accumulator
  else factorialTail(n - 1, accumulator * n)

// Annotating n * badFactorial(n - 1) with @tailrec fails compilation.
@main def run(): Unit =
  println(factorialTail(5, 1))
