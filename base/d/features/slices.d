import std.algorithm : sum;
import std.stdio : writeln;

void main() {
    int[] items = [10, 20, 30, 40, 50];
    int[] middle = items[1 .. 4];
    writeln(middle.sum);
}
