import std.conv : ConvException, to;
import std.stdio : writeln;

bool tryParsePort(string text, out int port) {
    try {
        port = to!int(text);
        return true;
    } catch (ConvException) {
        return false;
    }
}

void main() {
    int port;
    bool okValid = tryParsePort("8080", port);
    writeln(okValid, " ", port);
    bool okInvalid = tryParsePort("abc", port);
    writeln(okInvalid, " ", port);
}
