val base = 10

fun addBase(x: Int): Int = x + base

fun callWithLocalBase(): Pair<Int, Int> {
    val base = 100
    return addBase(5) to base
}

val (resolved, callerLocal) = callWithLocalBase()
println("addBase(5)=$resolved, callerLocal=$callerLocal")
