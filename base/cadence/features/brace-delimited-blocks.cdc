access(all) fun clamp(_ value: Int, _ low: Int, _ high: Int): Int {
    if value < low {
        return low
    }
    if value > high {
        return high
    }
    return value
}

access(all) fun main(): [Int] {
    return [
        clamp(15, 0, 10),
        clamp(-3, 0, 10),
        clamp(7, 0, 10)
    ]
}
