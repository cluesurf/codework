func sumPair(a: Int64, b: Int64): Int64 {
    let left = a + 1
    let right = b + 1
    return left + right
}

main() {
    println(sumPair(3, 4))
    println(sumPair(0, 0))
}
