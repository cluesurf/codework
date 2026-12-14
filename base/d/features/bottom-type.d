import std.stdio : writeln;

noreturn fail(string message) {
    throw new Exception(message);
}

int requirePositive(int n) {
    return n > 0 ? n : fail("expected positive integer");
}

void main() {
    writeln(requirePositive(8));
}
