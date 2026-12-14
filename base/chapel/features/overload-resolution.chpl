proc describe(value: int): string {
  return "int: " + value: string;
}

proc describe(value: string): string {
  return "text: " + value;
}

proc describe(first: int, second: int): string {
  return "pair: " + (first + second): string;
}

assert(describe(42) == "int: 42");
assert(describe("hi") == "text: hi");
assert(describe(3, 4) == "pair: 7");
writeln(describe(42));
writeln(describe("hi"));
writeln(describe(3, 4));
