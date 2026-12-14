int clamp (int value, int low, int high) {
    if (value < low) {
        return low;
    } else if (value > high) {
        return high;
    } else {
        return value;
    }
}

void main () {
    print ("%d %d %d\n", clamp (15, 0, 10), clamp (-3, 0, 10), clamp (7, 0, 10));
}
