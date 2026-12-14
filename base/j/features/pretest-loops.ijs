NB. while. tests its condition before entering the body so n = 1 runs zero times.
halvings =: 3 : 0
  n =. y
  steps =. 0
  while. n > 1 do.
    n =. <. n % 2
    steps =. steps + 1
  end.
  steps
)

r1 =: halvings 16   NB. 4
r2 =: halvings 1    NB. 0
ok =: (r1 = 4) *. (r2 = 0)
