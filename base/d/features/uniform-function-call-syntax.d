import std.stdio : writeln;
import std.string : toUpper;

string shout(string text) {
    return text.toUpper() ~ "!";
}

void main() {
    writeln("hello".shout());
}
