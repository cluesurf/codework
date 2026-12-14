import std.stdio : writefln, writeln;
import std.utf : byDchar;

void main() {
    string badge = "\u03BB \U0001F680";
    writeln(badge);
    uint[] scalarValues;
    foreach (dchar codePoint; badge.byDchar) {
        scalarValues ~= cast(uint) codePoint;
    }
    writefln("[0x%04X, 0x%04X, 0x%05X]", scalarValues[0], scalarValues[1], scalarValues[2]);
}
