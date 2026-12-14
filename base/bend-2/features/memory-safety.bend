# Affine ownership ensures safe single-owner updates without tracing GC.
type IntList:
  case Nil:
  case Cons:
    head: U64
    tail: IntList

def sum_list(xs: IntList) -> U64 & IntList:
  match xs:
    case Nil{}:
      (0, Nil{})
    case Cons{+head, tail}:
      match sum_list(tail):
        case (acc, rebuilt):
          (head + acc, Cons{head, rebuilt})

def list_len(xs: IntList) -> U64:
  match xs:
    case Nil{}: 0
    case Cons{_, tail}: 1 + list_len(tail)

def main() -> U64 & U64:
  match sum_list(Cons{2, Cons{4, Cons{6, Nil{}}}}):
    case (total, returned):
      (total, list_len(Cons{8, returned}))
