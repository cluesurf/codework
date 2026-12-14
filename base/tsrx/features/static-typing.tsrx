export function lineTotal(unitPrice: number, quantity: number): number {
  return unitPrice * quantity
}

console.log(lineTotal(15, 3))
