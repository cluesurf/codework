type IntOp = proc(x: int): int;

proc addOne(x: int): int {
  return x + 1;
}

proc square(x: int): int {
  return x * x;
}

proc applyAll(ops: [] IntOp, start: int): int {
  var value = start;
  for op in ops {
    value = op(value);
  }
  return value;
}

var pipeline: [0..1] IntOp = [addOne, square];
const result = applyAll(pipeline, 3);
assert(result == 16);
writeln(result);
