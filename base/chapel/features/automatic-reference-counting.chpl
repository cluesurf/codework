use List;

var deinitLog: list(string);

class TrackedBuffer {
  var label: string;

  proc deinit() {
    deinitLog.pushBack("deinit:" + this.label);
  }
}

var first: shared TrackedBuffer? = new shared TrackedBuffer("alpha");
var second: shared TrackedBuffer? = first;

first = nil;
assert(deinitLog.size == 0);

second = nil;
assert(deinitLog.size == 1 && deinitLog[0] == "deinit:alpha");
writeln(deinitLog);
