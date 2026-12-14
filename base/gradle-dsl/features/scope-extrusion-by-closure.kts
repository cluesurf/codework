fun makeAdder(offset: Int): (Int) -> Int {
    val captured = offset
    return { value -> value + captured }
}

val addSeven = makeAdder(7)
val addTen = makeAdder(10)

println(addSeven(5))
println(addTen(5))
