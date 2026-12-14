import std.stdio : writeln;

string greet(string name, string punctuation = "!") {
    return "Hello, " ~ name ~ punctuation;
}

void main() {
    writeln(greet("Ada"));
    writeln(greet("Ada", "?"));
}
