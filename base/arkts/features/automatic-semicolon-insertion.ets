export function formatTotal(price: number, tax: number): number {
  const subtotal: number = price
  const total: number = subtotal + tax
  return total
}

const firstTotal: number = formatTotal(100, 8)
const secondTotal: number = formatTotal(25, 0)
console.log(firstTotal, secondTotal)
