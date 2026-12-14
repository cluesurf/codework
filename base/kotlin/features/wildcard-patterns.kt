fun <A, B, C> middle(triple: Triple<A, B, C>): B {
    val (_, y, _) = triple
    return y
}

fun main() {
    println(middle(Triple(1, 42, 9)))
    println(middle(Triple("a", "b", "c")))
}
