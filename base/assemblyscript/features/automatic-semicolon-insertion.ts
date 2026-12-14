export function formatTotal(price: i32, tax: i32): i32 {
  const subtotal: i32 = price
  const total: i32 = subtotal + tax
  return total
}

assert(formatTotal(100, 8) == 108)
assert(formatTotal(25, 0) == 25)
