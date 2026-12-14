Halvings(var n: int): int {
    var steps := 0
    for n > 1 {
        n /= 2
        steps += 1
    }
    return steps
}

export Main(sys: &System): WriteError!void {
    zero := Halvings(1)
    three := Halvings(8)
    try sys.Print("{zero} {three}\n", (zero, three))
}
