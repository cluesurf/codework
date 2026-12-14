fun blockScopeDemo(): Pair<Int, Int> {
    val total = 10
    val innerTotal = run {
        val total = 25
        total
    }
    return innerTotal to total
}

fun main() {
    println(blockScopeDemo())
}
