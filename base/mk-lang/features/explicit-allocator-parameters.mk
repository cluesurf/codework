import std.mem

JoinWithDash(a: &Alloc, left: str, right: str): OutOfMemory!HeapText {
    var out := HeapText.New(a)
    onerr out.Free(a)
    try out.Push(a, left)
    try out.Push(a, "-")
    try out.Push(a, right)
    return out
}

export Main(sys: &System): WriteError!void {
    var stack_buf: [64]u8 = [0; 64]
    var fixed := mem.Fixed.New(mut stack_buf[..])
    joined := JoinWithDash(fixed.Alloc(), "foo", "bar") else { return }
    defer joined.Free(fixed.Alloc())
    var failing := mem.Failing.New(fixed.Alloc(), 0)
    failed := JoinWithDash(failing.Alloc(), "foo", "bar") else e {
        try sys.Print("{text} / {e}\n", (text: joined.Str(), e))
        return
    }
    failed.Free(failing.Alloc())
}
