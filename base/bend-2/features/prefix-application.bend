def add(a: I64, b: I64) -> I64:
  a + b

def mul(a: I64, b: I64) -> I64:
  a * b

def compute_scaled(a: I64, b: I64, c: I64) -> I64:
  mul(add(a, b), c)

def main() -> I64 & I64:
  (compute_scaled(3, 4, 5), compute_scaled(2, 6, 3))
