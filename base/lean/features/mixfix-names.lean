def choose (condition : Bool) (onTrue onFalse : α) : α :=
  match condition with
  | true => onTrue
  | false => onFalse

notation:10 "if_mix " c " then_mix " t " else_mix " e => choose c t e

def firstBranch : Nat := if_mix true then_mix 10 else_mix 20
def secondBranch : Nat := if_mix false then_mix 10 else_mix 20
