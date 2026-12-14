type Vec(-A: Type, n: Nat):
  case VNil: Vec(A, 0n)
  case VCons(-k: Nat, head: A, tail: Vec(A, k)): Vec(A, 1n + k)

def add(a: Nat, b: Nat) -> Nat:
  match a:
    case 0n:
      b
    case 1n + p:
      1n + add(p, b)

def transport_vec(-A: Type, -n: Nat, -m: Nat, eq: Nat{n == m}, vec: Vec(A, n)) -> Vec(A, m):
  rewrite eq
  vec

def main() -> Vec(I64, 3n):
  sample = VCons{1, VCons{2, VCons{3, VNil{}}}}
  transport_vec(I64, add(2n, 1n), 3n, finally, sample)
