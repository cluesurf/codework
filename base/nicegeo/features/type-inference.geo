def doubledSum : Int :=
  let nums := [1, 2, 3]
  let doubled := map (fun x => x * 2) nums
  foldl (fun acc x => acc + x) 0 doubled
