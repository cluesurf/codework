type NatList:
  case Nil:
  case Cons:
    head: Nat
    tail: NatList

def add(a: Nat, b: Nat) -> Nat:
  match a:
    case 0n:
      b
    case 1n + p:
      1n + add(p, b)

def append(xs: NatList, ys: NatList) -> NatList:
  match xs:
    case Nil{}:
      ys
    case Cons{head, tail}:
      Cons{head, append(tail, ys)}

def two_plus_three() -> Nat{add(2n, 3n) == 5n}:
  finally

def append_check() -> NatList{append(Cons{1n, Cons{2n, Nil{}}}, Cons{3n, Nil{}}) == Cons{1n, Cons{2n, Cons{3n, Nil{}}}}}:
  finally
