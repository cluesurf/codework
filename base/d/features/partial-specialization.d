import std.stdio : writeln;

struct TypeLabel(T) {
    enum string name = "value";
}

struct TypeLabel(T : U*, U) {
    enum string name = "pointer";
}

void main() {
    writeln(TypeLabel!int.name);
    writeln(TypeLabel!(int*).name);
}
