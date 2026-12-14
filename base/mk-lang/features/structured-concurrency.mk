Compute(out: mut int, value: int) {
    *out = value
}

RunScoped(io: Io): int {
    var left := 0
    var right := 0
    scope s := io.Scope() {
        s.go Compute(mut left, 2 * 21)
        s.go Compute(mut right, 1 + 1)
    }
    return left + right
}

export Main(sys: &System): WriteError!void {
    total := RunScoped(sys.io)
    try sys.Print("{total}\n", (total))
}
