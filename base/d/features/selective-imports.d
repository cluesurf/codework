import std.algorithm.comparison : max, min;
import std.stdio : writeln;

void main() {
    writeln(min(3, 7), " ", max(3, 7));
    // Calling `abs(-3)` or `clamp(5, 0, 10)` fails to compile because only `min` and `max` were imported.
}
