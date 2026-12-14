def multiply(a: U64) -> (U64 -> U64):
  lambda b: a * b

def main() -> U64:
  double = multiply(2)
  double(9)
