proc makeAdder(param step: int) {
  return proc(x: int): int {
    return x + step;
  };
}

const addFive = makeAdder(5);
const addTen = makeAdder(10);

assert(addFive(7) == 12);
assert(addTen(3) == 13);
writeln(addFive(7));
writeln(addTen(3));
