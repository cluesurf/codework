import std.algorithm : sum;
import std.range : iota;
import std.stdio : writeln;

int sumEvenRange(int start, int endInclusive, int step) {
    return iota(start, endInclusive + 1, step).sum;
}

void main() {
    writeln(sumEvenRange(2, 10, 2));
}
