// serve-d provides hover signature `string greet(string name)`
// and go-to-definition across the workspace over LSP.
import std.stdio : writeln;

public string greet(string name) {
    return "Hello, " ~ name ~ "!";
}

void main() {
    writeln(greet("Ada"));
}
