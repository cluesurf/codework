fun <A, B> secondValue(pair: Pair<A, B>): B {
    val (_, second) = pair
    return second
}

fun main() {
    println(secondValue(10 to 42))
    println(secondValue("skip" to "keep"))
}
