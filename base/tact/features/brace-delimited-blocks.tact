fun clamp(value: Int, low: Int, high: Int): Int {
    if (value < low) {
        return low;
    } else if (value > high) {
        return high;
    } else {
        return value;
    }
}
