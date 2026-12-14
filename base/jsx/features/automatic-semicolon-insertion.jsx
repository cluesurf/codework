export function formatTotal(price, tax) {
  const subtotal = price
  const total = subtotal + tax
  return total
}

export function TotalBadge({ price, tax }) {
  return <span>{formatTotal(price, tax)}</span>
}
