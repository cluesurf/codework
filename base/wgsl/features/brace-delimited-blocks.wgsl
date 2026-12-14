fn clampValue(value: i32, low: i32, high: i32) -> i32 {
    if (value < low) {
        return low;
    } else if (value > high) {
        return high;
    } else {
        return value;
    }
}
