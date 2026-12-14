; Reassign a mutable local variable and return its final value
procedure(finalScore()
  let((score)
    score = 10
    score = score + 15
    score = 40
    score
  )
)

printf("%d\n" finalScore())
