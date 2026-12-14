# Generate HTML API documentation with: roc docs
module [add_tax]

## Compute the tax-inclusive price from a base `price` and fractional `rate`.
##
## - `price`: pre-tax amount in decimal currency units.
## - `rate`: tax rate such as `0.08dec` for 8%.
add_tax : Dec, Dec -> Dec
add_tax = |price, rate|
    price + price * rate

expect add_tax(100.00dec, 0.08dec) == 108.00dec
