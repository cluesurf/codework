import std.stdio : writeln;

int countDigits(int n) {
    int digits = 0;
    do {
        n /= 10;
        digits++;
    } while (n > 0);
    return digits;
}

void main() {
    writeln(countDigits(0), " ", countDigits(4096));
}
