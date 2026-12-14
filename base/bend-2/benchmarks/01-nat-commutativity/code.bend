def add(a: Nat, b: Nat) -> Nat:
  match a:
    case 0n:
      b
    case 1n + p:
      1n + add(p, b)

def add_zero_left(a: Nat) -> Nat{add(0n, a) == a}:
  finally

def add_zero_right(a: Nat) -> Nat{add(a, 0n) == a}:
  match a:
    case 0n:
      finally
    case 1n + p:
      rewrite add_zero_right(p)
      finally

def add_succ_right(a: Nat, b: Nat) -> Nat{add(a, 1n + b) == 1n + add(a, b)}:
  match a:
    case 0n:
      finally
    case 1n + p:
      rewrite add_succ_right(p, b)
      finally

def add_commutativity(a: Nat, b: Nat) -> Nat{add(a, b) == add(b, a)}:
  match a:
    case 0n:
      rewrite add_zero_right(b)
      finally
    case 1n + p:
      rewrite add_commutativity(p, b)
      rewrite add_succ_right(b, p)
      finally
