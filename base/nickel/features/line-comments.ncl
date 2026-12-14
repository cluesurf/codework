# Double a numeric value and return the product.
let double_value = fun number =>
  number * 2 # multiply input by 2
in
{
  positive = double_value 6,
  negative = double_value (-3),
}
