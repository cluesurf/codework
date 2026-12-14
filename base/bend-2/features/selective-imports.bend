from stats import min, max

def bounds(a: U64, b: U64) -> U64 & U64:
  # Only `min` and `max` enter scope; `abs` remains unbound.
  (min(a, b), max(a, b))

def main() -> U64 & U64:
  bounds(3, 7)
