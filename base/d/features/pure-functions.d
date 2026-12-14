import std.stdio : writeln;

int squareSum(int a, int b) pure nothrow @nogc @safe {
    // writeln(a); // compile error: pure function cannot call impure function writeln
    return a * a + b * b;
}

void main() {
    writeln(squareSum(3, 4));
}
