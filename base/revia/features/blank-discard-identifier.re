re 0.1 compact
unit @discard

fn @second_value(%pair: (int, int)) -> int {
  (_, %second) = %pair
  return %second
}

fn @demo() -> int {
  return @second_value((10, 42))
}
