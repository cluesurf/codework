-- Generate browsable HTML API docs with Lean's `doc-gen4` library (`lake build :docs`).
/--
Computes the tax-inclusive total for `price` at fractional tax `rate`.
-/
def addTax (price rate : Float) : Float :=
  price * (1.0 + rate)

def totalWithTax : Float :=
  addTax 100.0 0.08
