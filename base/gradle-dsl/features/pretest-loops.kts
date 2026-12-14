fun halvings(value: Int): Int {
    var current = value
    var steps = 0
    while (current > 1) {
        current /= 2
        steps += 1
    }
    return steps
}

println(halvings(16))
println(halvings(1))
