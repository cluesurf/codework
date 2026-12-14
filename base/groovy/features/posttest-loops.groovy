// Groovy 3+ supports Java-style do-while posttest loops.
int countDigits(int n) {
    int remaining = Math.abs(n)
    int digits = 0
    do {
        remaining = remaining.intdiv(10) as int
        digits++
    } while (remaining > 0)
    return digits
}

assert countDigits(0) == 1
assert countDigits(4096) == 4
println([countDigits(0), countDigits(4096)])
