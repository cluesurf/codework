def sumSlice (xs : &Vec Int) : Int :=
  foldl (fun acc x => acc + x) 0 xs

def borrowThenMutate : Int :=
  let mut items := vec [10, 20, 30]
  let total := sumSlice (&items)
  push (&mut items) total
  total
