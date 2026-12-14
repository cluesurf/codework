fn clamp(value, low, high) {
    if value < low {
        return low;
    }
    if value > high {
        return high;
    }
    value
}

print(clamp(-5, 0, 10));  // 0
print(clamp(14, 0, 10));  // 10
print(clamp(7, 0, 10));   // 7
