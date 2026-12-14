SumHeapArray(a: &Alloc): OutOfMemory!int {
    buf := try Box[[4]int].New(a, [5, 10, 15, 20])
    var total := 0
    for x in *buf.Ref() {
        total += x
    }
    // Free consumes the linear Box, releasing the exact allocation and preventing use-after-free.
    buf.Free(a)
    return total
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    total := try SumHeapArray(sys.heap.Alloc())
    try sys.Print("{total}\n", (total))
}
