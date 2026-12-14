func parity(n: Int64): String {
    let label = if (n % 2 == 0) {
        "even"
    } else {
        "odd"
    }
    return label
}

main() {
    println(parity(4))
    println(parity(7))
}
