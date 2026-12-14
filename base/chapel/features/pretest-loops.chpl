proc halvings(in n: int): int {
  var steps = 0;
  while n > 1 {
    n /= 2;
    steps += 1;
  }
  return steps;
}

assert(halvings(16) == 4);
assert(halvings(1) == 0);
writeln(halvings(16));
writeln(halvings(1));
