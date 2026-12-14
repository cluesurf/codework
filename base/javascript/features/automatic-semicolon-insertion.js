function formatTotal(price, tax) {
  const subtotal = price
  const total = subtotal + tax
  return total
}

console.log(formatTotal(100, 8))
console.log(formatTotal(25, 0))
