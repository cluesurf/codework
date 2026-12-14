function clamp(value, low, high) {
    if (value < low) {
        return low;
    } else if (value > high) {
        return high;
    } else {
        return value;
    }
}

print(clamp(-5, 0, 10) + ", " + clamp(14, 0, 10) + ", " + clamp(7, 0, 10) + "\n");
