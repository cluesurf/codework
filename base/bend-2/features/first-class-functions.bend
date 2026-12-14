type FnList:
  case Nil:
  case Cons:
    head: U64 -> U64
    tail: FnList

def add_one(x: U64) -> U64:
  x + 1

def square(+x: U64) -> U64:
  x * x

def apply_all(fns: FnList, value: U64) -> U64:
  match fns:
    case Nil{}:
      value
    case Cons{fn, rest}:
      apply_all(rest, fn(value))

def main() -> U64:
  apply_all(Cons{add_one, Cons{square, Nil{}}}, 3)
