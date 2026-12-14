error DivZero

Divide(numerator: int, divisor: int): DivZero!int {
    if divisor == 0 {
        fail DivZero
    }
    return numerator / divisor
}

EvalFormula(divisor: int): DivZero!int {
    quotient := try Divide(10, divisor)
    return quotient + 5
}

export Main(sys: &System): WriteError!void {
    for d in [5, 0] {
        val := EvalFormula(d) else e {
            try sys.Print("d={d}: {e}\n", (d, e))
            continue
        }
        try sys.Print("d={d}: {val}\n", (d, val))
    }
}
