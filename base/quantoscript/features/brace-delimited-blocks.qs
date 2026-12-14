func clamp(value, low, high) {
    if value < low {
        return low
    } maybe value > high {
        return high
    } else {
        return value
    }
}

print(clamp(-3, 0, 10))
print(clamp(5, 0, 10))
print(clamp(15, 0, 10))
