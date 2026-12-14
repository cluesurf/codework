type IntList:
  case Nil:
  case Cons:
    head: U64
    tail: IntList

def sum_doubled(items: IntList) -> U64:
  match items:
    case Nil{}:
      0
    case Cons{head, tail}:
      doubled = head * 2
      rest = sum_doubled(tail)
      doubled + rest

def main() -> U64:
  numbers = Cons{1, Cons{2, Cons{3, Nil{}}}}
  sum_doubled(numbers)
