Factorial(n: int): int {
    var acc := 1
    for i in 2..(n + 1) {
        acc *= i
    }
    return acc
}

const FactSix = Factorial(6)

export Main(sys: &System): WriteError!void {
    try sys.Print("{FactSix}\n", (FactSix))
}
