import std.stdio : writeln;

void main() {
    bool isReady = true;
    bool hasError = false;
    // bool invalid = 2; // compile error: cannot implicitly convert int 2 to bool
    writeln(isReady && !hasError);
    writeln(!isReady || hasError || (3 > 5));
    writeln(is(typeof(true) == bool));
}
