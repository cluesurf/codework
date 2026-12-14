-- Replacing `(f x)` with `?_` makes Lean report a typed hole expecting `Int`
-- with local context `f : Int → Int` and `x : Int`.
def applyTwice (f : Int → Int) (x : Int) : Int :=
  f (f x)

def result : Int :=
  applyTwice (· + 3) 4
