def apply_twice(+fn: U64 -> U64, value: U64) -> U64:
  fn(fn(value))

def main() -> U64 & U64:
  first = apply_twice(lambda x: x + 3, 4)
  second = apply_twice(lambda x: x * 2, 3)
  (first, second)
