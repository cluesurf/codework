export function lineTotal(unitPrice: number, quantity: number): number {
  return unitPrice * quantity;
}

export function LineItem({ unitPrice, quantity }: { unitPrice: number; quantity: number }) {
  return <span>${lineTotal(unitPrice, quantity)}</span>;
}

console.log(lineTotal(15, 3));
