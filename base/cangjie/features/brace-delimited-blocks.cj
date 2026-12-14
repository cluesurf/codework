func clamp(value: Int64, low: Int64, high: Int64): Int64 {
    if (value < low) {
        return low
    }
    if (value > high) {
        return high
    }
    return value
}

main() {
    println(clamp(15, 0, 10))
    println(clamp(-3, 0, 10))
    println(clamp(7, 0, 10))
}
