SendValue(io: Io, ch: &Chan[int]) {
    ch.Send(io, 21) else {}
}

export Main(sys: &System): OutOfMemory|Closed|Canceled|WriteError!void {
    a := sys.heap.Alloc()
    ch := try Chan[int].New(a, 1)
    defer ch.Free(a)
    var value := 0
    scope s := sys.io.Scope() {
        s.go SendValue(sys.io, &ch)
        value = try ch.Recv(sys.io)
    }
    doubled := value * 2
    try sys.Print("{doubled}\n", (doubled))
}
