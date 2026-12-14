def inspect : Int × Int → Int × (Int × Int)
  | whole@(x, y) => (x + y, whole)

def firstPair : Int × (Int × Int) := inspect (3, 7)
def secondPair : Int × (Int × Int) := inspect (0, 5)

theorem aliasCheck : firstPair = (10, (3, 7)) ∧ secondPair = (5, (0, 5)) :=
  ⟨rfl, rfl⟩
