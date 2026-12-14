import "./code"

export Main(sys: &System): Error!void {
    if sys.args.Len() < 5 {
        try sys.Print("Usage: test.mk <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n", ())
        return
    }

    let inputPath = sys.args[1]
    let outputPath = sys.args[2]
    let outW = try sys.ParseInt(sys.args[3])
    let outH = try sys.ParseInt(sys.args[4])

    let raw = try sys.fs.ReadBytes(sys.alloc, inputPath)
    defer sys.alloc.FreeSlice(raw)

    let res = try ProcessImage(sys.alloc, raw, outW, outH)
    defer sys.alloc.FreeSlice(res.pixels)

    let header = try String.Format(sys.alloc, "P5\n{w} {h}\n255\n", (w: outW, h: outH))
    let headerBytes = header.Bytes()
    var outBuf = try sys.alloc.AllocSlice<u8>(headerBytes.Len() + res.pixels.Len(), 0)
    defer sys.alloc.FreeSlice(outBuf)

    var i: i64 = 0
    while i < headerBytes.Len() {
        outBuf[i] = headerBytes[i]
        i += 1
    }
    var j: i64 = 0
    while j < res.pixels.Len() {
        outBuf[headerBytes.Len() + j] = res.pixels[j]
        j += 1
    }

    try sys.fs.WriteBytes(outputPath, outBuf)
    try sys.Print(
        "dimensions {w}x{h} min {lo} max {hi} mean {m:.4} sum {s}\n",
        (w: outW, h: outH, lo: res.minByte, hi: res.maxByte, m: res.mean, s: res.sum),
    )
}
