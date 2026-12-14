import std.stdio : writeln;

int sumPowersBelow(int limit) {
    int total = 0;
    for (int x = 1; x < limit; x *= 2) {
        total += x;
    }
    return total;
}

void main() {
    writeln(sumPowersBelow(100), " ", sumPowersBelow(10));
}
