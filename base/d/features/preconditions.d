import std.stdio : writeln;

int safeDiv(int a, int b)
in (b != 0, "divisor must be nonzero") {
    return a / b;
}

void main() {
    int divisor = 2;
    if (divisor != 0) {
        writeln(safeDiv(10, divisor));
    }
    // safeDiv(10, 0); // triggers AssertError precondition violation
}
