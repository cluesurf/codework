; Pretest while loop halves n while n > 1
procedure(halvings(n)
  let(((count 0))
    while(n > 1
      n = n / 2
      count = count + 1
    )
    count
  )
)

printf("1->%d 16->%d\n" halvings(1) halvings(16))
