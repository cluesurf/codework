import std.stdio : writeln;

size_t countTypes(Ts...)(Ts values) {
    return Ts.length;
}

void main() {
    writeln(countTypes(1, "a", true), " ", countTypes());
}
