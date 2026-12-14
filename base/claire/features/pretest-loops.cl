[halvings(n:integer) : integer ->
  let cur := n,
      steps := 0 in
    (while (cur > 1)
       (cur := cur / 2,
        steps :+ 1),
     steps)]
