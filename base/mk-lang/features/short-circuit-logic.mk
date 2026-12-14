SafeDivides(divisor: int, dividend: int): bool {
    return divisor != 0 && (dividend % divisor == 0)
}

ProbeSideEffect(probe_count: mut int): bool {
    *probe_count += 1
    return true
}

export Main(sys: &System): WriteError!void {
    var probe_count := 0
    divides := SafeDivides(0, 10)
    short_or := true || ProbeSideEffect(mut probe_count)
    try sys.Print("{divides} {short_or} calls={probe_count}\n", (divides, short_or, probe_count))
}
