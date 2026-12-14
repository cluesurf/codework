fun makeAdder(offset: Int): (Int) -> Int {
    val delta = offset
    return { value -> value + delta }
}

fun main() {
    val addSeven = makeAdder(7)
    val addTen = makeAdder(10)
    println(addSeven(5))
    println(addTen(5))
}
