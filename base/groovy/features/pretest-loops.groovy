int halvings(int n) {
    int current = n
    int steps = 0
    while (current > 1) {
        current = current.intdiv(2) as int
        steps++
    }
    return steps
}

assert halvings(16) == 4
assert halvings(1) == 0
println([halvings(16), halvings(1)])
