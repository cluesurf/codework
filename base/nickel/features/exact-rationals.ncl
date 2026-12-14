# Nickel stores every Number as an exact arbitrary-precision rational.
let sum = (1 / 3) + (1 / 6) in
let product = (2 / 3) * (9 / 4) in
{
  sum = sum,
  sum_is_half = sum == (1 / 2),
  product = product,
  product_is_three_halves = product == (3 / 2),
}
