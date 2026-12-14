import std.stdio : writeln;

int applyTwice(Fn)(Fn operation, int value) {
    return operation(operation(value));
}

void main() {
    writeln(applyTwice((int x) => x + 3, 4));
    writeln(applyTwice((int x) => x * 2, 3));
}
