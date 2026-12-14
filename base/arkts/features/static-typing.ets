export function lineTotal(unitPrice: number, quantity: number): number {
  return unitPrice * quantity;
}

// Passing mismatched types such as lineTotal("15", 3) is rejected at compile time.
console.log(lineTotal(15, 3));
