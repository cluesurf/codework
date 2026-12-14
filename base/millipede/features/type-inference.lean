def doubledSum : Nat :=
  let numbers := [1, 2, 3]
  let doubled := numbers.map (fun x => x * 2)
  let total := doubled.foldl (fun acc x => acc + x) 0
  total

#eval doubledSum -- 12
