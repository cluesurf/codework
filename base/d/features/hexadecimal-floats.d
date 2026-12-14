import std.stdio : writeln;

void main() {
    double exactHalfPlus = 0x1.8p-1;
    double sixteen = 0x1.0p4;
    writeln(exactHalfPlus == 0.75, " ", exactHalfPlus, " ", sixteen);
}
