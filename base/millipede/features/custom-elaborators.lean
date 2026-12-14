import Lean
open Lean Elab Term

syntax "double_term(" term ")" : term

elab_rules : term
  | `(double_term($e)) => do
    let termExpr ← elabTerm e none
    Meta.mkAppM ``HAdd.hAdd #[termExpr, termExpr]

#eval double_term(21) -- 42
