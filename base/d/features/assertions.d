import std.stdio : writeln;

int positiveRatio(int numerator, int denominator) {
    assert(denominator > 0, "denominator must be positive");
    return numerator / denominator;
}

void main() {
    writeln(positiveRatio(10, 2));
    // positiveRatio(10, 0); // triggers AssertError at runtime
}
