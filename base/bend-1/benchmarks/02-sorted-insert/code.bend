type IntList:
  Nil
  Cons { head, ~tail }

def is_sorted_from(prev, xs):
  match xs:
    case IntList/Nil:
      return 1
    case IntList/Cons:
      if prev <= xs.head:
        return is_sorted_from(xs.head, xs.tail)
      else:
        return 0

def is_sorted(xs):
  match xs:
    case IntList/Nil:
      return 1
    case IntList/Cons:
      return is_sorted_from(xs.head, xs.tail)

def insert_sorted(x, xs):
  match xs:
    case IntList/Nil:
      return IntList/Cons { head: x, tail: IntList/Nil }
    case IntList/Cons:
      if x <= xs.head:
        return IntList/Cons { head: x, tail: IntList/Cons { head: xs.head, tail: xs.tail } }
      else:
        return IntList/Cons { head: xs.head, tail: insert_sorted(x, xs.tail) }

def member(target, xs):
  fold xs:
    case IntList/Nil:
      return 0
    case IntList/Cons:
      if target == xs.head:
        return 1
      else:
        return xs.tail

def check_membership_range(x, xs, updated, limit):
  bend y = 0:
    when y <= limit:
      lhs = member(y, updated)
      rhs = (y == x) | member(y, xs)
      return (lhs == rhs) & fork(y + 1)
    else:
      return 1

def check_insert_case(x, xs, limit):
  updated = insert_sorted(x, xs)
  return is_sorted(updated) & check_membership_range(x, xs, updated, limit)
