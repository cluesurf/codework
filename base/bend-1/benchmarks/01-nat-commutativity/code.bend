type Unary:
  Zero
  Succ { ~predecessor }

def to_unary(n):
  bend k = n:
    when k == 0:
      return Unary/Zero
    else:
      return Unary/Succ { predecessor: fork(k - 1) }

def from_unary(u):
  fold u:
    case Unary/Zero:
      return 0
    case Unary/Succ:
      return 1 + u.predecessor

def add_unary(a, b):
  fold a:
    case Unary/Zero:
      return b
    case Unary/Succ:
      return Unary/Succ { predecessor: a.predecessor }

def check_pair(a, b):
  ua = to_unary(a)
  ub = to_unary(b)
  id_left = (from_unary(add_unary(Unary/Zero, ua)) == a)
  id_right = (from_unary(add_unary(ua, Unary/Zero)) == a)
  comm = (from_unary(add_unary(ua, ub)) == from_unary(add_unary(ub, ua)))
  return id_left & id_right & comm
