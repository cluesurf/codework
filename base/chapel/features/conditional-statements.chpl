use List;

proc record_sign(n: int, ref log: list(string)) {
  if n > 0 {
    log.pushBack("pos");
  } else if n == 0 {
    log.pushBack("zero");
  } else {
    log.pushBack("neg");
  }
}

var log: list(string);
record_sign(4, log);
record_sign(0, log);
record_sign(-9, log);
assert(log[0] == "pos" && log[1] == "zero" && log[2] == "neg");
writeln(log);
