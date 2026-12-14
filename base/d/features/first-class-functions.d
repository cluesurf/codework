import std.stdio : writeln;

int addOne(int x) {
    return x + 1;
}

int square(int x) {
    return x * x;
}

int applyAll(int function(int)[] operations, int value) {
    foreach (operation; operations) {
        value = operation(value);
    }
    return value;
}

void main() {
    writeln(applyAll([&addOne, &square], 3));
}
