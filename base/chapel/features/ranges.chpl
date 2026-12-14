proc sumEvenRange(low: int, high: int, step: int): int {
  const evens = low..high by step;
  return + reduce evens;
}

assert(sumEvenRange(2, 10, 2) == 30);
writeln(sumEvenRange(2, 10, 2));
