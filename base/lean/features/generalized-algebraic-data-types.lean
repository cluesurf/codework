inductive Expr : Type → Type where
  | intLit : Int → Expr Int
  | boolLit : Bool → Expr Bool
  | add : Expr Int → Expr Int → Expr Int

def eval : Expr α → α
  | .intLit n => n
  | .boolLit b => b
  | .add left right => eval left + eval right

def sumValue : Int := eval (.add (.intLit 2) (.intLit 5))
def flagValue : Bool := eval (.boolLit true)
