func halvings(n: Int64): Int64 {
    var current = n
    var steps = 0
    while (current > 1) {
        current /= 2
        steps += 1
    }
    return steps
}

main() {
    println(halvings(16))
    println(halvings(1))
}
