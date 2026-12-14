import std.stdio : writeln;

alias BinaryCOp = extern (C) int function(int, int) nothrow @nogc;

extern (C) int addIntegers(int left, int right) nothrow @nogc {
    return left + right;
}

int invokeCAbi(BinaryCOp callback, int left, int right) {
    return callback(left, right);
}

void main() {
    writeln(invokeCAbi(&addIntegers, 19, 23));
}
