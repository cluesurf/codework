import std.algorithm : map, sum;
import std.stdio : writeln;

void main() {
    auto numbers = [1, 2, 3];
    auto doubled = numbers.map!(n => n * 2);
    auto total = doubled.sum;
    writeln(total);
}
