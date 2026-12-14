import std.stdio : writeln;

int divideSafe(int a, int b) pure @safe {
    if (b == 0) {
        throw new Exception("division by zero");
    }
    return a / b;
}

int addExact(int a, int b) pure nothrow @nogc @safe {
    // divideSafe(a, b); // compile error: nothrow function cannot call throwing divideSafe
    return a + b;
}

void main() {
    writeln(divideSafe(10, 2), " ", addExact(3, 4));
}
