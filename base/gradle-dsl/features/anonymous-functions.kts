fun makeAdder(step: Int): (Int) -> Int = fun(value: Int): Int {
    return value + step
}

val addFive = makeAdder(5)

println(addFive(7))
println(makeAdder(10)(3))
