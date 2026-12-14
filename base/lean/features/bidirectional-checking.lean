def applyToTen (fn : Int → Int) : Int :=
  fn 10

def eleven : Int := applyToTen (fun x => x + 1)
def twenty : Int := applyToTen (fun x => x * 2)

theorem checkResults : eleven = 11 ∧ twenty = 20 :=
  ⟨rfl, rfl⟩
