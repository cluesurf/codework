fun addOne(value: Int): Int = value + 1
fun square(value: Int): Int = value * value

fun applyAll(operations: List<(Int) -> Int>, initial: Int): Int =
    operations.fold(initial) { current, operation -> operation(current) }

val pipeline: List<(Int) -> Int> = listOf(::addOne, ::square)
println(applyAll(pipeline, 3))
