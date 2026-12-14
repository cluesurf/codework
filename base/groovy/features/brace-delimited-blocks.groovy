int clamp(int value, int low, int high) {
    if (value < low) {
        return low
    }
    if (value > high) {
        return high
    }
    return value
}

assert clamp(15, 0, 10) == 10
assert clamp(-3, 0, 10) == 0
assert clamp(7, 0, 10) == 7
println([clamp(15, 0, 10), clamp(-3, 0, 10), clamp(7, 0, 10)])
