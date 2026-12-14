import std.stdio : writeln;

void main() {
    immutable(ubyte)[] magic = cast(immutable(ubyte)[]) x"50 4E 47 0A";
    writeln(magic);
    writeln(magic.length);
}
