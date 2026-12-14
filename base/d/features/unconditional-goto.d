import std.stdio : writeln;

string process(bool firstOk, bool secondOk) {
    string result = "ok";
    if (!firstOk) {
        result = "err1";
        goto cleanup;
    }
    if (!secondOk) {
        result = "err2";
        goto cleanup;
    }
cleanup:
    return result ~ "+cleaned";
}

void main() {
    writeln(process(true, true));
    writeln(process(false, true));
}
