def applyTwice (fn : Int -> Int) (value : Int) : Int :=
  fn (fn value)

#eval applyTwice (fun x => x + 3) 4
