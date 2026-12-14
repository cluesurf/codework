type Vec(-A: Type, n: Nat):
  case VNil: Vec(A, 0n)
  case VCons(-k: Nat, head: A, tail: Vec(A, k)): Vec(A, 1n + k)

# Index `1n + k` rules out `VNil` statically, so matching only `VCons` is exhaustive.
def safe_head(-A: Type, -k: Nat, vec: Vec(A, 1n + k)) -> A:
  match vec:
    case VCons{head, _}:
      head

def main() -> U64:
  safe_head(U64, 0n, VCons{10, VNil{}})
