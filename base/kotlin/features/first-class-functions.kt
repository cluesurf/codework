fun addOne(x: Int): Int = x + 1
fun square(x: Int): Int = x * x

fun applyAll(operations: List<(Int) -> Int>, initial: Int): Int =
    operations.fold(initial) { value, operation -> operation(value) }

fun main() {
    val pipeline: List<(Int) -> Int> = listOf(::addOne, ::square)
    println(applyAll(pipeline, 3))
}
