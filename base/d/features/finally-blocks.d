import std.stdio : writeln;

void runWithCleanup(bool shouldFail, ref string[] log) {
    try {
        log ~= "open";
        if (shouldFail) {
            throw new Exception("failed");
        }
    } finally {
        log ~= "closed";
    }
}

void main() {
    string[] okLog;
    runWithCleanup(false, okLog);
    string[] failLog;
    try {
        runWithCleanup(true, failLog);
    } catch (Exception) {
    }
    writeln(okLog, " ", failLog);
}
