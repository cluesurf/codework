use List;

var dropLog: list(string);

record ScopeGuard {
  var name: string;

  proc deinit() {
    dropLog.pushBack("drop:" + this.name);
  }
}

{
  var outer = new ScopeGuard("outer");
  {
    var inner = new ScopeGuard("inner");
  }
}

assert(dropLog.size == 2 && dropLog[0] == "drop:inner" && dropLog[1] == "drop:outer");
writeln(dropLog);
