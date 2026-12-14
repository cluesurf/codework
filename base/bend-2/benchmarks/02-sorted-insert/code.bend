type NatList:
  case Nil:
  case Cons:
    head: Nat
    tail: NatList

def bool_and(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      b
    case False{}:
      False{}

def bool_or(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      True{}
    case False{}:
      b

def nat_eq(x: Nat, y: Nat) -> Bool:
  match x y:
    case 0n 0n:
      True{}
    case 0n 1n + yp:
      False{}
    case 1n + xp 0n:
      False{}
    case 1n + xp 1n + yp:
      nat_eq(xp, yp)

def less_or_equal(x: Nat, y: Nat) -> Bool:
  match x y:
    case 0n _:
      True{}
    case 1n + xp 0n:
      False{}
    case 1n + xp 1n + yp:
      less_or_equal(xp, yp)

def less_or_equal_total(x: Nat, y: Nat, h: Bool{less_or_equal(x, y) == False{}}) -> Bool{less_or_equal(y, x) == True{}}:
  match x y:
    case 0n 0n:
      absurd(h)
    case 0n 1n + yp:
      absurd(h)
    case 1n + xp 0n:
      finally
    case 1n + xp 1n + yp:
      less_or_equal_total(xp, yp, h)

def is_sorted(xs: NatList) -> Bool:
  match xs:
    case Nil{}:
      True{}
    case Cons{head, tail}:
      match tail:
        case Nil{}:
          True{}
        case Cons{next_val, rest}:
          bool_and(less_or_equal(head, next_val), is_sorted(Cons{next_val, rest}))

def insert_sorted(x: Nat, xs: NatList) -> NatList:
  match xs:
    case Nil{}:
      Cons{x, Nil{}}
    case Cons{head, tail}:
      match less_or_equal(x, head):
        case True{}:
          Cons{x, Cons{head, tail}}
        case False{}:
          Cons{head, insert_sorted(x, tail)}

def member(x: Nat, xs: NatList) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case Cons{head, tail}:
      bool_or(nat_eq(x, head), member(x, tail))

def bool_and_left(a: Bool, b: Bool, h: Bool{bool_and(a, b) == True{}}) -> Bool{a == True{}}:
  match a:
    case True{}:
      finally
    case False{}:
      absurd(h)

def bool_and_right(a: Bool, b: Bool, h: Bool{bool_and(a, b) == True{}}) -> Bool{b == True{}}:
  match a:
    case True{}:
      h
    case False{}:
      absurd(h)

def insert_sorted_cons(
  x: Nat,
  a: Nat,
  b: Nat,
  rest: NatList,
  exa: Bool{less_or_equal(x, a) == False{}},
  hab: Bool{less_or_equal(a, b) == True{}},
  ih: Bool{is_sorted(insert_sorted(x, Cons{b, rest})) == True{}}
) -> Bool{is_sorted(Cons{a, insert_sorted(x, Cons{b, rest})}) == True{}}:
  match less_or_equal(x, b):
    case True{}:
      rewrite less_or_equal_total(x, a, exa)
      ih
    case False{}:
      rewrite hab
      ih

def insert_preserves_sorted(x: Nat, xs: NatList, h: Bool{is_sorted(xs) == True{}}) -> Bool{is_sorted(insert_sorted(x, xs)) == True{}}:
  match xs:
    case Nil{}:
      finally
    case Cons{head, tail}:
      match tail:
        case Nil{}:
          match less_or_equal(x, head) with eq:
            case True{}:
              rewrite eq
              finally
            case False{}:
              rewrite less_or_equal_total(x, head, eq)
              finally
        case Cons{next_val, rest}:
          hab = bool_and_left(less_or_equal(head, next_val), is_sorted(Cons{next_val, rest}), h)
          hrest = bool_and_right(less_or_equal(head, next_val), is_sorted(Cons{next_val, rest}), h)
          match less_or_equal(x, head) with eq:
            case True{}:
              rewrite eq
              h
            case False{}:
              insert_sorted_cons(x, head, next_val, rest, eq, hab, insert_preserves_sorted(x, Cons{next_val, rest}, hrest))

def insert_membership(x: Nat, y: Nat, xs: NatList) -> Bool{member(y, insert_sorted(x, xs)) == bool_or(nat_eq(y, x), member(y, xs))}:
  match xs:
    case Nil{}:
      finally
    case Cons{head, tail}:
      match less_or_equal(x, head):
        case True{}:
          finally
        case False{}:
          rewrite insert_membership(x, y, tail)
          match nat_eq(y, head):
            case True{}:
              match nat_eq(y, x):
                case True{}:
                  finally
                case False{}:
                  finally
            case False{}:
              finally
