var probeCount = 0

fun safeDivides(divisor: Int, dividend: Int): Boolean =
    divisor != 0 && (dividend % divisor == 0)

fun probeSideEffect(): Boolean {
    probeCount += 1
    return true
}

fun main() {
    println(safeDivides(0, 10))
    println(safeDivides(5, 10))
    val shortCircuited = true || probeSideEffect()
    println("shortCircuited=$shortCircuited, probeCount=$probeCount")
}
