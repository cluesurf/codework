# Pure functions have no IO capability; console output or mutation is rejected statically.
def square_sum(+a: U64, +b: U64) -> U64:
  (a * a) + (b * b)

def square_sum_law() -> U64{square_sum(3, 4) == 25}:
  finally

def main() -> U64:
  square_sum(3, 4)
