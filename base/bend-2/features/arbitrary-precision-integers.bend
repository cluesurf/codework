def pow_nat(+base: Nat, exp: Nat) -> Nat:
  match exp:
    case 0n:
      1n
    case 1n + p:
      base * pow_nat(base, p)

def factorial(n: Nat) -> Nat:
  match n:
    case 0n:
      1n
    case 1n + p:
      (1n + p) * factorial(p)

def main() -> Nat & Nat:
  # `Nat` grows arbitrarily without 64-bit overflow for 2^100 and 30!.
  (pow_nat(2n, 100n), factorial(30n))
