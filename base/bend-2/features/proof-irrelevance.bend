# Any two proofs of the same proposition reduce to equal witnesses by conversion.
type Holds:
  case Witness:

def proof_irrel(p1: Holds, p2: Holds) -> Holds{p1 == p2}:
  match p1 p2:
    case Witness{} Witness{}:
      finally

def same_under_function(f: Holds -> Nat, p1: Holds, p2: Holds) -> Nat{f(p1) == f(p2)}:
  rewrite proof_irrel(p1, p2)
  finally
