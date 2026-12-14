def rectArea : Nat := Id.run do
  let width := 4
  let height := 5
  return width * height

def area : Nat :=
  rectArea
