import std.stdio : writeln;

void main() {
    uint maskA = 0b1100;
    uint maskB = 0b1010;
    writeln(maskA & maskB);
    writeln(maskA | maskB);
    writeln(maskA ^ maskB);
    writeln((~maskA) & 0b1111);
}
