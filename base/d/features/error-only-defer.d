import std.stdio : writeln;

string createResource(bool shouldFail, ref string[] log) {
    string resource = "handle";
    log ~= "allocated";
    scope (failure) log ~= "rollback";
    if (shouldFail) {
        throw new Exception("setup failed");
    }
    return resource;
}

void main() {
    string[] okLog;
    auto handle = createResource(false, okLog);
    string[] failLog;
    try {
        createResource(true, failLog);
    } catch (Exception) {
    }
    writeln(handle, " ", okLog, " ", failLog);
}
