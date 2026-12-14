def applyTwice (fn : α → α) (value : α) : α :=
  fn (fn value)

def result : Nat :=
  applyTwice (fun x => x + 3) 4
