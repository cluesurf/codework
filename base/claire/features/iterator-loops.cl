[totalLength() : integer ->
  let words := list<string>("ant", "bear", "cat"),
      total := 0 in
    (for w in words total :+ length(w),
     total)] // 10
