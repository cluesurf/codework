import std.conv : to;
import std.stdio : writeln;

int parsePositive(string text) {
    int value = to!int(text);
    if (value <= 0) {
        throw new Exception("expected positive integer");
    }
    return value;
}

int safePositive(string text) {
    try {
        return parsePositive(text);
    } catch (Exception) {
        return 0;
    }
}

void main() {
    writeln(safePositive("12"), " ", safePositive("-4"));
}
