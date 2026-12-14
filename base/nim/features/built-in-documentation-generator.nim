# Generate HTML API documentation with: nim doc tax.nim
proc addTax*(price, rate: float): float =
  ## Adds `rate` to `price` and returns the tax-inclusive total.
  price * (1.0 + rate)

echo addTax(100.0, 0.08)
