import std.stdio : writeln;

int sumPositive(const(int)[] items) {
    int total = 0;
    foreach (item; items) {
        if (item < 0) {
            continue;
        }
        total += item;
    }
    return total;
}

void main() {
    writeln(sumPositive([3, -1, 4, -2, 5]), " ", sumPositive([-5, -1]));
}
