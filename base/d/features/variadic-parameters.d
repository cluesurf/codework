import std.stdio : writeln;

int sumAll(int[] values...) {
    int total = 0;
    foreach (value; values) {
        total += value;
    }
    return total;
}

void main() {
    writeln(sumAll(1, 2, 3, 4), " ", sumAll());
}
