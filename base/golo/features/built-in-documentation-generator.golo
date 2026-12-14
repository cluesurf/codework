module demo.Pricing

----
Computes the tax-inclusive total for a price and tax rate.

- `price`: base amount
- `rate`: fractional tax rate
- returns: `price * (1.0 + rate)`
----
function addTax = |price, rate| -> price * (1.0 + rate)

# Generate API docs: golo doc --format html pricing.golo
function main = |args| {
  println(addTax(100.0, 0.08))
}
