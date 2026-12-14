import std.stdio : writeln;

int readAt(const(int)[] numbers, size_t index) {
    return numbers[index];
}

void main() {
    int[3] numbers = [10, 20, 30];
    writeln(readAt(numbers[], 2));
    // readAt(numbers[], 5); // throws core.exception.RangeError at runtime
}
