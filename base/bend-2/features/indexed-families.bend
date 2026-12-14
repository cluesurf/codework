type Even(n: Nat):
  case EvZero: Even(0n)
  case EvStep(-n: Nat, prev: Even(n)): Even(2n + n)

def even_four() -> Even(4n):
  # No constructor inhabits `Even(3n)`, so only even indices typecheck.
  EvStep{EvStep{EvZero{}}}

def main() -> Even(4n):
  even_four()
