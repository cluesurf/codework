import std.stdio : writeln;

long powerFixed(int exponent)(long base) {
    long result = 1;
    static foreach (_; 0 .. exponent) {
        result *= base;
    }
    return result;
}

void main() {
    writeln(powerFixed!3(4), " ", powerFixed!5(2));
}
