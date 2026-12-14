import std.stdio : writeln;

void recordSign(int n, ref string[] log) {
    if (n > 0) {
        log ~= "pos";
    } else if (n == 0) {
        log ~= "zero";
    } else {
        log ~= "neg";
    }
}

void main() {
    string[] log;
    recordSign(4, log);
    recordSign(0, log);
    recordSign(-9, log);
    writeln(log);
}
