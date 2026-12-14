re 0.1 compact
unit @pricing

fn @line_total(%unit_price: int, %quantity: int) -> int {
  return %unit_price * %quantity
}

fn @demo() -> int {
  // Passing a text.utf8 where int is required fails static type checking.
  return @line_total(15, 3)
}
