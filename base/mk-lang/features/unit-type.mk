// `void` marks a function returning no value; a single-variant enum gives a comparable unit value.
enum Unit {
    Value
}

RecordPing(): Unit {
    return Unit.Value
}

export Main(sys: &System): WriteError!void {
    done := RecordPing()
    same := done == Unit.Value
    try sys.Print("{same}\n", (same))
}
