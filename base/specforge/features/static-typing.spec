spec "line-total" {
  version "0.1.0"
}

use "@specforge/software"

type integer_amount "Signed 64-bit integer quantity or price" {
  status verified
}

behavior line_total "Compute unit_price * quantity with static integer types" {
  status   verified
  contract "line_total(unit_price: integer_amount, quantity: integer_amount) -> integer_amount == unit_price * quantity"
  types    [integer_amount]

  verify unit "line_total(15, 3) returns 45"
}
