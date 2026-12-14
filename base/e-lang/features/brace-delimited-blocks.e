def clamp(value :int, low :int, high :int) :int {
    if (value < low) {
        return low
    }
    if (value > high) {
        return high
    }
    return value
}

println(clamp(-5, 0, 10))
println(clamp(15, 0, 10))
println(clamp(7, 0, 10))
