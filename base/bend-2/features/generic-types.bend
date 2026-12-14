type Seq(-A: Type):
  case Nil:
  case Cons:
    head: A
    tail: Seq(A)

def first_or_default(-T: Type, items: Seq(T), fallback: T) -> T:
  match items:
    case Nil{}:
      fallback
    case Cons{head, _}:
      head

def main() -> U64 & String:
  num = first_or_default(U64, Cons{10, Cons{20, Nil{}}}, 0)
  label = first_or_default(String, Nil{}, "none")
  (num, label)
