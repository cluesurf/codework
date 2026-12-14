import std.stdio : writeln;

int delegate(int) makeAdder(int offset) {
    return (int value) => value + offset;
}

void main() {
    auto addSeven = makeAdder(7);
    auto addTen = makeAdder(10);
    writeln(addSeven(5), " ", addTen(5));
}
