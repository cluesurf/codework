int halvings(int n) {
    int steps = 0
    while (n > 1) {
        n = n.intdiv(2) as int
        steps++
    }
    return steps
}

assert halvings(1) == 0
assert halvings(16) == 4
