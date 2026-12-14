func comparePair(x: Int64, y: Int64): String {
    match ((x, y)) {
        case (a, b) where a == b => "equal"
        case (a, b) where a > b => "greater"
        case _ => "less"
    }
}

main() {
    println(comparePair(3, 3))
    println(comparePair(5, 2))
    println(comparePair(1, 4))
}
