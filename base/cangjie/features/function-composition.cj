func increment(x: Int64): Int64 {
    return x + 1
}

func square(x: Int64): Int64 {
    return x * x
}

main() {
    let incrementThenSquare = increment ~> square
    println(incrementThenSquare(4))
}
