fun applyTwice(operation: (Int) -> Int, value: Int): Int =
    operation(operation(value))

println(applyTwice({ x -> x + 3 }, 4))
println(applyTwice({ x -> x * 2 }, 3))
