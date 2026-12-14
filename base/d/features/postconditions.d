import std.stdio : writeln;

int absVal(int x)
out (result; result >= 0 && (result == x || result == -x)) {
    return x < 0 ? -x : x;
}

void main() {
    writeln(absVal(-7), " ", absVal(4));
}
