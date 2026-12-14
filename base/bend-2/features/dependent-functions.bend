type Vec(-A: Type, n: Nat):
  case VNil: Vec(A, 0n)
  case VCons(-k: Nat, head: A, tail: Vec(A, k)): Vec(A, 1n + k)

def head(-A: Type, -n: Nat, xs: Vec(A, 1n + n)) -> A:
  match xs:
    case VCons{first, _}:
      first

def main() -> U64:
  sample = VCons{10, VCons{20, VNil{}}}
  # Calling `head(U64, 0n, VNil{})` is rejected at compile time.
  head(U64, 1n, sample)
