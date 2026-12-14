import Lean

def scaleFactor : Nat := 3

elab "scaled_expr " x:term : term => do
  let scaleLit := Lean.Syntax.mkNumLit (toString scaleFactor)
  let quoted ← `($scaleLit * $x)
  Lean.Elab.Term.elabTerm quoted none

def evaluateWithFive : Nat :=
  let x := 5
  scaled_expr x

theorem scaledCheck : evaluateWithFive = 15 :=
  rfl
