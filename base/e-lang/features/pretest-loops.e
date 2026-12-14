def halvings(var n :int) :int {
    var steps := 0
    while (n > 1) {
        n //= 2
        steps += 1
    }
    return steps
}

println([halvings(1), halvings(16)])
