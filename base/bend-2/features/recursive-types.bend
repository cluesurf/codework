type IntList:
  case Empty:
  case Cons:
    head: U64
    tail: IntList

def sum_list(xs: IntList) -> U64:
  match xs:
    case Empty{}:
      0
    case Cons{head, tail}:
      head + sum_list(tail)

def main() -> U64 & U64:
  sample = Cons{1, Cons{2, Cons{3, Empty{}}}}
  (sum_list(sample), sum_list(Empty{}))
