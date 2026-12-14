val base = 10

fun addBase(x: Int): Int = x + base

fun callWithLocalBase(): Int {
    val base = 100
    check(base == 100)
    return addBase(5)
}

fun main() {
    println(callWithLocalBase())
}
