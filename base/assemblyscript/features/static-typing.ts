export function lineTotal(unitPrice: i32, quantity: i32): i32 {
  return unitPrice * quantity;
}

assert(lineTotal(15, 3) == 45);
// Compile error: mismatched argument type is rejected before compilation finishes.
// lineTotal("15", 3);
