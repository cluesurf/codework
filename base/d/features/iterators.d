import std.algorithm : filter, map, sum;
import std.stdio : writeln;

int oddSquareSum(const(int)[] numbers) {
    return numbers
        .filter!(n => n % 2 != 0)
        .map!(n => n * n)
        .sum;
}

void main() {
    writeln(oddSquareSum([1, 2, 3, 4, 5]));
}
