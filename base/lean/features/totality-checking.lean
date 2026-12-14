-- Every non-`partial` definition in Lean is checked for both pattern coverage and termination.
def listLength : List α → Nat
  | [] => 0
  | _ :: rest => 1 + listLength rest

theorem sampleLength : listLength [1, 2, 3] = 3 :=
  rfl
