; Inline cond expression assigns tier directly without mutation
let((temp tier)
  temp = 22
  tier = cond(
    (temp >= 30 "hot")
    (temp >= 15 "mild")
    (t "cold")
  )
  printf("%s\n" tier)
)
