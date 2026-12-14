AddOne(x: int): int {
    return x + 1
}

Square(x: int): int {
    return x * x
}

export Main(sys: &System): WriteError!void {
    ops: [2]fn(int): int = [AddOne, Square]
    var value := 3
    for op in ops {
        value = op(value)
    }
    try sys.Print("{value}\n", (value))
}
