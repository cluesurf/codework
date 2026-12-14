re 0.1 compact
unit @by_value

fn @add_ten_locally(%amount: int) -> int {
  %local = %amount + 10
  return %local
}

fn @demo() -> (int, int) {
  %price = 50
  %returned = @add_ten_locally(%price)
  return (%returned, %price)
}
