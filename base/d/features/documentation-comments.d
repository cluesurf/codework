import std.stdio : writeln;

/**
 * Doubles an integer value.
 *
 * Params:
 *   n = The input integer to multiply by two.
 *
 * Returns:
 *   Twice the input value (`2 * n`).
 */
public int doubleValue(int n) {
    return n * 2;
}

void main() {
    writeln(doubleValue(6));
}
