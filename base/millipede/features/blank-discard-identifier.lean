def secondValue {α β : Type} (pair : α × β) : β :=
  let (_, second) := pair
  second

#eval secondValue ("ignored", 42)
