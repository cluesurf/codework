import std.stdio : writeln;

int activeValue() {
    /+
        int disabled = 10;
        /+
            int innerDisabled = 20;
            return disabled + innerDisabled;
        +/
        return disabled;
    +/
    return 42;
}

void main() {
    writeln(activeValue());
}
