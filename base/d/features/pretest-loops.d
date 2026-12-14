import std.stdio : writeln;

int halvings(int n) {
    int steps = 0;
    while (n > 1) {
        n /= 2;
        steps++;
    }
    return steps;
}

void main() {
    writeln(halvings(16), " ", halvings(1));
}
