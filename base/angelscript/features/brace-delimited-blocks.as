int clamp(int value, int low, int high) {
    if (value < low) {
        return low;
    } else if (value > high) {
        return high;
    } else {
        return value;
    }
}

void main() {
    print(clamp(-5, 0, 10) + " " + clamp(6, 0, 10) + " " + clamp(25, 0, 10) + "\n");
}
