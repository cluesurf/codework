import std.stdio : writeln;

void traceWork(ref string[] trace) {
    trace ~= "open";
    scope (exit) trace ~= "close";
    trace ~= "work";
}

string[] runWithTrace() {
    string[] trace;
    traceWork(trace);
    return trace;
}

void main() {
    writeln(runWithTrace());
}
