import code

def verify_identity() -> Nat{add(3n, 0n) == 3n}:
  add_zero_right(3n)

def verify_commutativity() -> Nat{add(2n, 3n) == add(3n, 2n)}:
  add_commutativity(2n, 3n)

def main() -> Nat:
  add(2n, 3n)
