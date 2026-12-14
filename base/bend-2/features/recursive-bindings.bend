def factorial(n: Nat) -> Nat:
  match n:
    case 0n:
      1n
    case 1n + p:
      (1n + p) * factorial(p)

def main() -> Nat & Nat:
  (factorial(5n), factorial(0n))
