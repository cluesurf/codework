import std.fs

// CountLines receives only a Reader and Arena: no Io, filesystem, or network access.
CountLines(r: mut Reader, a: &Arena): ReadError|OutOfMemory!int {
    var count := 0
    for _ := try r.Line(a) {
        count += 1
    }
    return count
}

export Main(sys: &System): fs.Error|ReadError|OutOfMemory|WriteError!void {
    var file := try fs.Open(sys.io, "/tmp/data.txt")
    defer file.Close(sys.io) else {}
    var buf: [4096]u8 = [0; 4096]
    var reader := file.Reader(sys.io, mut buf[..])
    lines := try CountLines(mut reader, sys.arena)
    try sys.Print("{lines}\n", (lines))
}
