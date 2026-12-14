// OpenSCAD shares immutable value and geometry nodes via reference counting
module tracked_buffer(label) {
  echo(str("acquire:", label));
  cube([10, 10, 10]);
}

// Two references to the same immutable value share storage without a tracing GC
first = "alpha";
second = first;

// When the final lexical reference leaves scope, the runtime frees its node deterministically
let (active = second) tracked_buffer(active);
