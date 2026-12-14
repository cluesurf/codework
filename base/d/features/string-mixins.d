import std.conv : text;
import std.stdio : writeln;

string makeConstDecl(string name, int value) pure {
    return text("enum ", name, " = ", value, ";");
}

void main() {
    mixin(makeConstDecl("answer", 42));
    static assert(answer == 42);
    writeln(answer);
}
