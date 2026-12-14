func countDigits(n: Int64): Int64 {
    var remaining = if (n < 0) { -n } else { n }
    var digits = 0
    do {
        digits += 1
        remaining /= 10
    } while (remaining > 0)
    return digits
}

main() {
    println(countDigits(0))
    println(countDigits(4096))
}
