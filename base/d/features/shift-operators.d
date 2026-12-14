import std.stdio : writeln;

void main() {
    int leftShift = 3 << 2;
    int arithmeticRight = -16 >> 2;
    int logicalRight = -16 >>> 2;
    writeln(leftShift, " ", arithmeticRight, " ", logicalRight);
}
