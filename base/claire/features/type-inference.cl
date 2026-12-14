[sumDoubled() : integer ->
  let nums := list(1, 2, 3),
      total := 0 in
    (for n in nums total :+ (n * 2),
     total)] // 12
