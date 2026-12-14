var probeCount = 0

fun safeDivides(divisor: Int, dividend: Int): Boolean =
    divisor != 0 && (dividend % divisor == 0)

fun probeSideEffect(): Boolean {
    probeCount += 1
    return true
}

val divided = safeDivides(0, 10)
val shortCircuited = true || probeSideEffect()

println("divided=$divided, shortCircuited=$shortCircuited, probeCount=$probeCount")
