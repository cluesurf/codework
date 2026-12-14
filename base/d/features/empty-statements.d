import std.stdio : writeln;

int sumNonZero(const(int)[] items) {
    int total = 0;
    foreach (item; items) {
        if (item == 0) {
            // Explicit empty block statement (D rejects a bare ';' as an if body).
        } else {
            total += item;
        }
    }
    return total;
}

void main() {
    writeln(sumNonZero([0, 4, 0, 6]), " ", sumNonZero([0, 0]));
}
