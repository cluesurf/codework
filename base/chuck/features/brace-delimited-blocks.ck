fun int clamp(int value, int low, int high) {
    if (value < low) {
        return low;
    }
    if (value > high) {
        return high;
    }
    return value;
}

<<< clamp(-5, 0, 10), clamp(4, 0, 10), clamp(25, 0, 10) >>>;
