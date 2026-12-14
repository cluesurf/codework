SumInto(xs: []int, out: mut int) {
    var total := 0
    for x in xs {
        total += x
    }
    *out = total
}

export Main(sys: &System): WriteError!void {
    nums := [2, 4, 6]
    var left := 0
    var right := 0
    scope s := sys.io.Scope() {
        s.go SumInto(nums[..], mut left)
        s.go SumInto(nums[..], mut right)
        // Passing `mut left` to two tasks fails at compile time (E0502).
    }
    try sys.Print("{left} {right}\n", (left, right))
}
