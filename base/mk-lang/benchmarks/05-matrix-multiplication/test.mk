import "./code"

export Main(sys: &System): Error!void {
    if sys.args.Len() < 2 {
        try sys.Print("Usage: test.mk <input_file>\n", ())
        return
    }

    let text = try sys.fs.ReadText(sys.alloc, sys.args[1])
    let tokens = try text.SplitWhitespace(sys.alloc)
    let size = try sys.ParseInt(tokens[0])
    let count = size * size

    var left = try sys.alloc.AllocSlice<f64>(count, 0.0)
    var right = try sys.alloc.AllocSlice<f64>(count, 0.0)
    defer sys.alloc.FreeSlice(left)
    defer sys.alloc.FreeSlice(right)

    var i: i64 = 0
    while i < count {
        left[i] = try sys.ParseFloat(tokens[1 + i])
        right[i] = try sys.ParseFloat(tokens[1 + count + i])
        i += 1
    }

    let product = try MultiplyMatrices(sys.alloc, size, left, right)
    defer sys.alloc.FreeSlice(product)
    let summary = SummarizeMatrix(size, product)

    try sys.Print("size {n}\n", (n: size))
    try sys.Print("trace {v:.6}\n", (v: summary.trace))
    try sys.Print("sum {v:.6}\n", (v: summary.sum))
    try sys.Print("corners {a:.6} {b:.6} {c:.6}\n", (a: summary.c0, b: summary.cm, c: summary.cl))
}
