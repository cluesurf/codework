Consume(buf: HeapText, a: &Alloc): int {
    length := buf.Len()
    buf.Free(a)
    return length
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    a := sys.heap.Alloc()
    var text := HeapText.New(a)
    try text.Push(a, "owned buffer")
    n := Consume(text, a)
    // Reading `text` after the move is rejected statically (E0401).
    try sys.Print("consumed {n} bytes\n", (n))
}
