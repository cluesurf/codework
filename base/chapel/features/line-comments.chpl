// Returns twice the given integer value.
proc doubleValue(n: int): int {
  return 2 * n; // Multiply the input by 2
}

assert(doubleValue(6) == 12);
assert(doubleValue(-3) == -6);
writeln(doubleValue(6));
writeln(doubleValue(-3));
