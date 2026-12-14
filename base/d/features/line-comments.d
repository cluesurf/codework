import std.stdio : writeln;

// Returns twice the given integer value.
int doubleValue(int n) {
    return 2 * n; // Multiply the input by 2
}

void main() {
    writeln(doubleValue(6), " ", doubleValue(-3));
}
