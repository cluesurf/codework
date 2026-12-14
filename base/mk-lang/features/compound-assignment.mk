struct IndexProbe {
    calls: int
}

IndexProbe.Next(mut self): int {
    self.calls += 1
    return 1
}

BumpSlot(counts: mut []int, probe: mut IndexProbe) {
    counts[probe.Next()] += 5
}

export Main(sys: &System): WriteError!void {
    var counts := [10, 20, 30]
    var probe := IndexProbe(calls: 0)
    BumpSlot(mut counts[..], mut probe)
    try sys.Print("slot={s} calls={c}\n", (s: counts[1], c: probe.calls))
}
