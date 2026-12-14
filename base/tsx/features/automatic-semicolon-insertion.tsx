export function formatTotal(price: number, tax: number): number {
  const subtotal = price
  const total = subtotal + tax
  return total
}

export const orderSummary = (
  <span>
    {formatTotal(100, 8)} / {formatTotal(25, 0)}
  </span>
)

console.log(formatTotal(100, 8))
console.log(formatTotal(25, 0))
