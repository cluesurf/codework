pub fn line_total(unit_price: Int, quantity: Int) -> Int {
  unit_price * quantity
}

pub fn total() -> Int {
  line_total(15, 3)
}
