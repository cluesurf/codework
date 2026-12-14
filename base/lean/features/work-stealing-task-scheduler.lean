def sumSquaresParallel (limit : Nat) : Nat :=
  let tasks : List (Task Nat) :=
    (List.range limit).map fun idx =>
      let n := idx + 1
      Task.spawn fun () => n * n
  tasks.foldl (fun acc task => acc + task.get) 0

def sixteenSum : Nat := sumSquaresParallel 16
def fourSum : Nat := sumSquaresParallel 4
