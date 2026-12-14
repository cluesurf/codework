FirstEven(nums: []int): int {
    for n in nums {
        if n % 2 == 0 {
            return n
        }
    }
    return -1
}

export Main(sys: &System): WriteError!void {
    xs := [3, 7, 8, 10]
    found := FirstEven(xs[..])
    try sys.Print("{found}\n", (found))
}
