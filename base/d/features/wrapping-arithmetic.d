import std.stdio : writeln;

ubyte wrappingAdd(ubyte left, ubyte right) {
    return cast(ubyte) (left + right);
}

ubyte wrappingSub(ubyte left, ubyte right) {
    return cast(ubyte) (left - right);
}

void main() {
    writeln(wrappingAdd(250, 10), " ", wrappingSub(2, 5));
}
