def apply_to_ten(fn: U64 -> U64) -> U64:
  fn(10)

def main() -> U64 & U64:
  # Expected type U64 flows into `x`; return type U64 synthesizes outward.
  first = apply_to_ten(lambda x: x + 1)
  second = apply_to_ten(lambda x: x * 2)
  (first, second)
