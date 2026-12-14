import std.stdio : writeln;

int clamp(int value, int low, int high) {
    if (value < low) {
        return low;
    }
    if (value > high) {
        return high;
    }
    return value;
}

void main() {
    writeln(clamp(15, 0, 10), " ", clamp(-3, 0, 10), " ", clamp(7, 0, 10));
}
