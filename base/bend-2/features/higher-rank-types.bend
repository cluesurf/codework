type Seq(-A: Type):
  case Nil:
  case Cons:
    head: A
    tail: Seq(A)

def seq_length(-A: Type, xs: Seq(A)) -> Nat:
  match xs:
    case Nil{}:
      0n
    case Cons{_, tail}:
      1n + seq_length(A, tail)

def apply_to_both(
  +transform: (-A: Type) -> Seq(A) -> Nat,
  numbers: Seq(U64),
  words: Seq(String),
) -> Nat & Nat:
  (transform(U64, numbers), transform(String, words))

def main() -> Nat & Nat:
  nums = Cons{1, Cons{2, Cons{3, Nil{}}}}
  words = Cons{"a", Cons{"b", Nil{}}}
  apply_to_both(seq_length, nums, words)
