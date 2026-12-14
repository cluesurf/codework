type IntList:
  case Nil:
  case Cons:
    head: I64
    tail: IntList

type Vec(-A: Type, n: Nat):
  case VNil: Vec(A, 0n)
  case VCons(-k: Nat, head: A, tail: Vec(A, k)): Vec(A, 1n + k)

type Sigma(-A: Type, -B: A -> Type):
  case DPair:
    fst: A
    snd: B(fst)

def filter_pos(xs: IntList) -> Sigma(Nat, lambda k: Vec(I64, k)):
  match xs:
    case Nil{}:
      DPair{0n, VNil{}}
    case Cons{+head, tail}:
      match filter_pos(tail):
        case DPair{k, rest}:
          if head > 0:
            DPair{1n + k, VCons{head, rest}}
          else:
            DPair{k, rest}

def main() -> Sigma(Nat, lambda k: Vec(I64, k)):
  filter_pos(Cons{-1, Cons{4, Cons{0, Cons{7, Nil{}}}}})
