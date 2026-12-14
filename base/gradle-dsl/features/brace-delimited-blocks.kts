fun clamp(value: Int, low: Int, high: Int): Int {
    if (value < low) {
        return low
    } else if (value > high) {
        return high
    } else {
        return value
    }
}

println(clamp(15, 0, 10))
println(clamp(-3, 0, 10))
println(clamp(7, 0, 10))
