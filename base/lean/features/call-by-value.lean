def addTenLocally (amount : Nat) : Nat := Id.run do
  let mut localAmount := amount
  localAmount := localAmount + 10
  return localAmount

def demo : Nat × Nat := Id.run do
  let mut price := 50
  let updated := addTenLocally price
  return (updated, price)

theorem callerUnchanged : demo = (60, 50) :=
  rfl
