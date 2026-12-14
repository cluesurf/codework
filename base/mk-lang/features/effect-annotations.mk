error DivZero

DivideSafe(a: int, b: int): DivZero!int {
    if b == 0 {
        fail DivZero
    }
    return a / b
}

export noalloc nosuspend nopanic AddExact(a: int, b: int): int {
    return a +% b
}

export Main(sys: &System): DivZero|WriteError!void {
    sum := AddExact(20, 22)
    quot := try DivideSafe(sum, 2)
    try sys.Print("{sum} {quot}\n", (sum, quot))
}
