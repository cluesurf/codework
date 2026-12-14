import std.conv : octal;
import std.stdio : writeln;

void main() {
    int fromBinary = 0b101010;
    int fromOctal = octal!52;
    int fromHex = 0x2A;
    writeln(fromBinary, " ", fromOctal, " ", fromHex);
    writeln(fromBinary == fromOctal && fromOctal == fromHex);
}
