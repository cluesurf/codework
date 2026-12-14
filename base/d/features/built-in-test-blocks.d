import std.stdio : writeln;

int add(int a, int b) {
    return a + b;
}

unittest {
    assert(add(2, 3) == 5);
}

void main() {
    writeln(add(2, 3));
}
