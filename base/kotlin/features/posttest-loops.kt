fun countDigits(start: Int): Int {
    var n = start
    var digits = 0
    do {
        n /= 10
        digits += 1
    } while (n != 0)
    return digits
}

fun main() {
    println(countDigits(0))
    println(countDigits(4096))
}
