use List;

iter fibonacci(): int {
  var a = 0;
  var b = 1;
  while true {
    yield a;
    const next = a + b;
    a = b;
    b = next;
  }
}

var firstSix: list(int);
for value in fibonacci() {
  firstSix.pushBack(value);
  if firstSix.size == 6 then break;
}

assert(firstSix.size == 6 && firstSix[5] == 5);
writeln(firstSix);
