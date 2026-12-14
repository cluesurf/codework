access(all) fun safeDiv(_ a: Int, _ b: Int): Int {
    pre {
        b != 0: "divisor must be non-zero"
    }
    return a / b
}

access(all) fun main(): Int {
    let divisor = 2
    if divisor != 0 {
        return safeDiv(10, divisor)
    }
    return 0
}
