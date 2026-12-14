def middle {α β γ : Type} (triple : α × β × γ) : β :=
  match triple with
  | (_, y, _) => y

#eval middle ("first", 42, true)
