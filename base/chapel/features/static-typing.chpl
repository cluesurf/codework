proc lineTotal(unitPrice: int, quantity: int): int {
  return unitPrice * quantity;
}

const total: int = lineTotal(15, 3);
// Passing a string for unitPrice is rejected before execution:
// const bad = lineTotal("15", 3);

assert(total == 45);
writeln(total);
