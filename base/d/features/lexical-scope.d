import std.stdio : writeln;

int base = 10;

int addBase(int x) {
    return x + base;
}

int callWithLocalBase() {
    int base = 100;
    return addBase(5);
}

void main() {
    writeln(callWithLocalBase());
}
