import std.stdio : writeln;

void main() {
    byte small = 127;
    ushort port = 65535;
    long counter = 1_000_000_000_000L;
    writeln(small.sizeof, " ", byte.max);
    writeln(port.sizeof, " ", ushort.max);
    writeln(counter.sizeof, " ", counter);
}
