import std.parallelism : parallel;
import std.stdio : writeln;

int[] parallelSquare(const(int)[] values) {
    auto squared = new int[values.length];
    foreach (index, value; parallel(values)) {
        squared[index] = value * value;
    }
    return squared;
}

void main() {
    writeln(parallelSquare([1, 2, 3, 4, 5, 6]));
    writeln(parallelSquare([]));
}
