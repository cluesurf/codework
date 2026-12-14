def divides(a: U64, b: U64) -> Bool:
  if a == 0:
    False{}
  else:
    (b % a) == 0

def main() -> Bool & Bool:
  # Built-in binary operators apply infix between operands.
  first = divides(3, 12)
  second = divides(5, 12)
  (first, second)
