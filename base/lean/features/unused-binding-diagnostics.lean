-- Lean's `linter.unusedVariables` flags unread locals like `let extra := width + height`.
-- Explicitly discarding with `_` resolves the diagnostic cleanly.
set_option linter.unusedVariables true

def computeArea (width height : Nat) : Nat :=
  let _ := width + height
  width * height

def area : Nat :=
  computeArea 4 5
