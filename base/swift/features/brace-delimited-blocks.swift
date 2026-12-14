func clamp(_ value: Int, low: Int, high: Int) -> Int {
    if value < low {
        return low
    } else if value > high {
        return high
    } else {
        return value
    }
}

print(clamp(15, low: 0, high: 10))
print(clamp(-3, low: 0, high: 10))
print(clamp(7, low: 0, high: 10))
