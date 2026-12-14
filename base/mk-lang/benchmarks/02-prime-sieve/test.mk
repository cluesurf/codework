import "./code"

export Main(sys: &System): Error!void {
    var limit: i64 = 1000000
    if sys.args.Len() > 1 {
        limit = sys.ParseInt(sys.args[1]) catch 1000000
    }
    let res = try SievePrimes(sys.alloc, limit)
    try sys.Print("{c} {lp} {s}\n", (c: res.count, lp: res.lastPrime, s: res.sum))
}
