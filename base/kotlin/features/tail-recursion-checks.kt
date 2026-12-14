tailrec fun factorialTail(n: Int, accumulator: Long = 1L): Long =
    if (n <= 1) accumulator else factorialTail(n - 1, accumulator * n)

// Annotating `n * badFactorial(n - 1)` with `tailrec` reports a non-tail-call diagnostic.
fun main() {
    println(factorialTail(5, 1L))
    println(factorialTail(10))
}
