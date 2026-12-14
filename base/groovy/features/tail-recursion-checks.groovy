import groovy.transform.TailRecursive

@TailRecursive
BigInteger factorialTail(int n, BigInteger accumulator = 1G) {
    if (n <= 1) {
        return accumulator
    }
    return factorialTail(n - 1, accumulator * n)
}

// Applying @TailRecursive to `n * badFactorial(n - 1)` fails at compile time.
assert factorialTail(5, 1G) == 120G
println factorialTail(5, 1G)
