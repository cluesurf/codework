import std.stdio : writeln;

int delegate(int) makeAdder(int step) {
    return (int value) => value + step;
}

void main() {
    auto addFive = makeAdder(5);
    writeln(addFive(7), " ", makeAdder(10)(3));
}
