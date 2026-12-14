import std.conv : ConvException, to;
import std.stdio : writeln;

class ParseError : Exception {
    this(string message, Throwable next = null) {
        super(message, next);
    }
}

class ConfigError : Exception {
    this(string message, Throwable next = null) {
        super(message, next);
    }
}

int parsePort(string text) {
    try {
        return to!int(text);
    } catch (ConvException) {
        throw new ParseError("invalid integer: " ~ text);
    }
}

int loadConfigPort(string text) {
    try {
        return parsePort(text);
    } catch (ParseError cause) {
        throw new ConfigError("failed to load port", cause);
    }
}

void main() {
    writeln(loadConfigPort("8080"));
    try {
        loadConfigPort("abc");
    } catch (ConfigError error) {
        writeln(error.msg, " -> ", error.next.msg);
    }
}
