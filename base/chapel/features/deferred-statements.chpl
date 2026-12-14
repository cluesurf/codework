use List;

proc runWithTrace(): list(string) {
  var trace: list(string);
  {
    trace.pushBack("open");
    defer {
      trace.pushBack("close");
    }
    trace.pushBack("work");
  }
  return trace;
}

const trace = runWithTrace();
assert(trace[0] == "open" && trace[1] == "work" && trace[2] == "close");
writeln(trace);
