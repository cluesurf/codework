import std.stdio : writeln;

int firstEven(const(int)[] numbers) {
    foreach (value; numbers) {
        if (value % 2 == 0) {
            return value;
        }
    }
    return -1;
}

void main() {
    writeln(firstEven([1, 3, 8, 10]), " ", firstEven([1, 3, 5]));
}
