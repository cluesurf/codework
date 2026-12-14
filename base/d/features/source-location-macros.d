import std.conv : text;
import std.stdio : writeln;

string logHere() {
    return text(__FILE__, ":", __LINE__);
}

void main() {
    writeln(logHere());
}
