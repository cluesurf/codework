fun countDigits(value: Int): Int {
    var remaining = kotlin.math.abs(value)
    var digits = 0
    do {
        remaining /= 10
        digits += 1
    } while (remaining > 0)
    return digits
}

println(countDigits(0))
println(countDigits(4096))
