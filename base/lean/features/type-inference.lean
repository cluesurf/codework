def total :=
  let items := [1, 2, 3]
  let doubled := items.map (· * 2)
  doubled.foldl (· + ·) 0
