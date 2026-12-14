type IntList:
  case Nil:
  case Cons:
    head: U64
    tail: IntList

# Structural recursion on `tail` verifies termination and full coverage.
def length(xs: IntList) -> Nat:
  match xs:
    case Nil{}:
      0n
    case Cons{_, tail}:
      1n + length(tail)

def main() -> Nat:
  length(Cons{1, Cons{2, Cons{3, Nil{}}}})
