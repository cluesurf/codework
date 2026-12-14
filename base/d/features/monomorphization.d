import std.stdio : writeln;

T addPair(T)(T left, T right) {
    return left + right;
}

void main() {
    auto intSum = addPair!int(4, 7);
    auto doubleSum = addPair!double(1.5, 3.0);
    writeln(intSum, " (", intSum.sizeof, " bytes)");
    writeln(doubleSum, " (", doubleSum.sizeof, " bytes)");
}
