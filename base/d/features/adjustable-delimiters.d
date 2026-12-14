import std.stdio : writeln;

void main() {
    string quoted = q"[she said "it's #ok#"]";
    writeln(quoted);
    writeln(quoted.length);
}
