import std.stdio : writeln;
import std.typecons : Tuple, tuple;

Tuple!(int, int) lastTwo(const(int)[] values) {
    return tuple(values[$ - 1], values[$ - 2]);
}

void main() {
    auto pair = lastTwo([10, 20, 30, 40, 50]);
    writeln(pair[0], " ", pair[1]);
}
