import std.conv : text;
import std.stdio : writeln;

string describe(int value) {
    return text("int: ", value);
}

string describe(string value) {
    return "text: " ~ value;
}

string describe(int first, int second) {
    return text("pair: ", first + second);
}

void main() {
    writeln(describe(42));
    writeln(describe("hi"));
    writeln(describe(3, 4));
}
