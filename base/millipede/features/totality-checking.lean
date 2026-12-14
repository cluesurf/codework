def listLength {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => 1 + listLength xs
termination_by xs => xs.length

#eval listLength [1, 2, 3] -- 3
