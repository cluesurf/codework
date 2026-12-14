const Base = 10

AddBase(x: int): int {
    return x + Base
}

Caller(): int {
    base := 100
    _ = base
    return AddBase(5)
}

export Main(sys: &System): WriteError!void {
    result := Caller()
    try sys.Print("{result}\n", (result))
}
