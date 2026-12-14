// Format in place with dfmt: dfmt --inplace formatter.d
import std.stdio : writeln;

string greet(string name) {
    return "Hello, " ~ name ~ "!";
}

void main() {
    writeln(greet("Ada"));
}
