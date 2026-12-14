type Empty:

def fail(-A: Type, proof: Empty) -> A:
  match proof:

def require_positive(n: I64, is_pos: Bool{(n > 0) == True{}}) -> I64:
  match n > 0 with eq:
    case True{}:
      n
    case False{}:
      rewrite eq
      absurd(is_pos)

def main() -> I64:
  require_positive(8, finally)
