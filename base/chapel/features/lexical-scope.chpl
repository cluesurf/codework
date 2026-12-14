const base = 10;

proc addBase(x: int): int {
  return x + base;
}

proc caller(): int {
  const base = 100;
  return addBase(5);
}

assert(caller() == 15);
writeln(caller());
