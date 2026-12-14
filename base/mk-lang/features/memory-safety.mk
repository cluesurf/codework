SumSlice(xs: []int): int {
    var total := 0
    for x in xs {
        total += x
    }
    return total
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    var nums := List[int].New(sys.arena)
    try nums.Push(10)
    try nums.Push(20)
    before := SumSlice(nums[..])
    try nums.Push(12)
    after := SumSlice(nums[..])
    try sys.Print("{before} {after}\n", (before, after))
}
