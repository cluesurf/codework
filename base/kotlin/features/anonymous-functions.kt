fun makeAdder(step: Int): (Int) -> Int = { value -> value + step }

fun main() {
    val addFive = makeAdder(5)
    println(addFive(7))
}
